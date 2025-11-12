import { Button, Card, Col, message, Row, Spin, Typography, Tag } from 'antd';
import { ChangeEvent, useRef, useState, useEffect } from 'react';
import { ethers } from 'ethers';
import ProofView from './ProofView';
import PuzzleView from './PuzzleView';
import {
  VERIFIER_CONTRACT_ADDRESS,
  VERIFIER_ABI,
  SEPOLIA_CHAIN_ID,
} from '../constants/ContractConstants';
import {
  formatProofForSolidity,
  formatPublicSignalsForSolidity,
} from '../utils/ProofFormatter';

export default function VerifyPannel() {
  const [puzzle, setPuzzle] = useState<number[]>(Array(81).fill(0));
  const [proof, setProof] = useState<string>('');
  const [verified, setVerified] = useState<boolean>(false);

  const puzzleFile = useRef(null);
  const proofFile = useRef(null);
  const [verifying, setVerifying] = useState<boolean>(false);
  const [verifyingOnChain, setVerifyingOnChain] = useState<boolean>(false);

  // Wallet connection state
  const [account, setAccount] = useState<string>('');
  const [provider, setProvider] = useState<ethers.providers.Web3Provider | null>(null);
  const [signer, setSigner] = useState<ethers.Signer | null>(null);
  const [isConnecting, setIsConnecting] = useState<boolean>(false);

  const [messageApi, contextHolder] = message.useMessage();

  const isValidPuzzleData = (puzzleData: number[]): boolean => {
    return puzzleData.length == 81;
  };

  const isValidProofData = (proofData: {
    pi_a: [];
    pi_b: [];
    pi_c: [];
    protocol: string;
    curve: string;
  }): boolean => {
    return proofData.protocol === 'groth16' && proofData.curve === 'bn128';
  };

  const onLoadPuzzle = () => {
    if (puzzleFile.current != null) {
      (puzzleFile.current as HTMLInputElement).click();
    }
    setVerified(false);
  };

  const onFileSelected = (event: ChangeEvent<HTMLInputElement>) => {
    event.stopPropagation();
    event.preventDefault();
    if (event.target.files != null && event.target.files.length > 0) {
      const file = event.target.files[0];
      const fileReader = new FileReader();
      fileReader.onload = (e) => {
        if (e.target != null) {
          try {
            const fileContent = JSON.parse(e.target.result as string);
            if (event.target == puzzleFile.current) {
              if (isValidPuzzleData(fileContent)) {
                setPuzzle(fileContent);
              } else {
                messageApi.error('Selected file is not valid puzzle file!');
              }
            } else if (event.target == proofFile.current) {
              if (isValidProofData(fileContent)) {
                setProof(JSON.stringify(fileContent));
              } else {
                messageApi.error('Selected file is not valid proof file!');
              }
            }
          } catch (error) {
            messageApi.error('You selected wrong file!');
          }
        }
      };
      fileReader.readAsText(file, 'UTF-8');
    }
  };

  const onLoadProof = () => {
    setVerified(false);
    if (proofFile.current != null) {
      (proofFile.current as HTMLInputElement).click();
    }
  };

  // Check if MetaMask is installed
  const checkMetaMask = (): boolean => {
    if (typeof window.ethereum === 'undefined') {
      messageApi.error('MetaMask is not installed. Please install MetaMask to connect wallet.');
      return false;
    }
    return true;
  };

  // Connect wallet
  const connectWallet = async () => {
    if (!checkMetaMask()) return;

    setIsConnecting(true);
    try {
      const ethereum = window.ethereum;
      if (!ethereum) {
        messageApi.error('MetaMask is not available');
        setIsConnecting(false);
        return;
      }
      
      // Request account access
      const accounts = await ethereum.request({
        method: 'eth_requestAccounts',
      });

      if (accounts.length === 0) {
        messageApi.error('No accounts found. Please unlock MetaMask.');
        setIsConnecting(false);
        return;
      }

      // Create provider and signer
      const web3Provider = new ethers.providers.Web3Provider(ethereum as any);
      const web3Signer = web3Provider.getSigner();
      
      // Check network
      const network = await web3Provider.getNetwork();
      if (network.chainId !== SEPOLIA_CHAIN_ID) {
        messageApi.warning(
          `Please switch to Sepolia testnet (Chain ID: ${SEPOLIA_CHAIN_ID}). Current: ${network.chainId}`,
          5
        );
        // Optionally, prompt to switch network
        try {
          await ethereum.request({
            method: 'wallet_switchEthereumChain',
            params: [{ chainId: `0x${SEPOLIA_CHAIN_ID.toString(16)}` }],
          });
        } catch (switchError: any) {
          // This error code indicates that the chain has not been added to MetaMask
          if (switchError.code === 4902) {
            messageApi.error('Sepolia testnet is not added to MetaMask. Please add it manually.');
          }
        }
      }

      setProvider(web3Provider);
      setSigner(web3Signer);
      setAccount(accounts[0]);
      messageApi.success('Wallet connected successfully!', 3);
    } catch (error: any) {
      console.error('Error connecting wallet:', error);
      messageApi.error(`Failed to connect wallet: ${error.message}`);
    } finally {
      setIsConnecting(false);
    }
  };

  // Disconnect wallet
  const disconnectWallet = () => {
    setAccount('');
    setProvider(null);
    setSigner(null);
    messageApi.info('Wallet disconnected');
  };

  // Listen for account changes
  useEffect(() => {
    if (typeof window.ethereum !== 'undefined' && window.ethereum) {
      const ethereum = window.ethereum;
      const handleAccountsChanged = (accounts: string[]) => {
        if (accounts.length === 0) {
          disconnectWallet();
        } else {
          setAccount(accounts[0]);
        }
      };

      const handleChainChanged = () => {
        window.location.reload();
      };

      ethereum.on('accountsChanged', handleAccountsChanged);
      ethereum.on('chainChanged', handleChainChanged);

      return () => {
        ethereum.removeListener('accountsChanged', handleAccountsChanged);
        ethereum.removeListener('chainChanged', handleChainChanged);
      };
    }
  }, []);

  // Off-chain verification (existing)
  const onVerifyProof = async () => {
    if (proof === '') {
      messageApi.error('Please select your proof file!');
      return;
    }

    const vkey = await fetch('sudoku_verify_key.json').then((res) => {
      return res.json();
    });

    setVerifying(true);

    //
    // This first "1" is the circuit's output signal, which means the solution is correct.
    //
    const publicSignals = ['1', ...puzzle];
    const proofData = JSON.parse(proof);
    const res = await (window as any).snarkjs.groth16.verify(vkey, publicSignals, proofData);

    setVerifying(false);

    if (res) {
      messageApi.success('Your proof is verified. You solved the puzzle.', 5);
    } else {
      messageApi.error("Your proof isn't correct.", 5);
    }
    setVerified(res);
  };

  // On-chain verification
  const onVerifyProofOnChain = async () => {
    if (!signer || !provider) {
      messageApi.error('Please connect your wallet first!');
      return;
    }

    if (proof === '') {
      messageApi.error('Please select your proof file!');
      return;
    }

    if (puzzle.every((val) => val === 0)) {
      messageApi.error('Please load puzzle first!');
      return;
    }

    // Check contract address
    if (!VERIFIER_CONTRACT_ADDRESS) {
      messageApi.error('Contract address not configured. Please update VERIFIER_CONTRACT_ADDRESS in ContractConstants.ts');
      return;
    }

    setVerifyingOnChain(true);

    try {
      // Parse proof
      const proofData = JSON.parse(proof);

      // Format proof for Solidity
      const formattedProof = formatProofForSolidity(proofData);

      // Format public signals
      const publicSignals = formatPublicSignalsForSolidity('1', puzzle);

      // Create contract instance (use provider for view function)
      const verifierContract = new ethers.Contract(
        VERIFIER_CONTRACT_ADDRESS,
        VERIFIER_ABI,
        provider
      );

      messageApi.info('Verifying proof on-chain...', 3);

      // Call verifyProof as view function (read-only, no transaction)
      const isValid = await verifierContract.verifyProof(
        formattedProof._pA,
        formattedProof._pB,
        formattedProof._pC,
        publicSignals
      );

      if (isValid) {
        messageApi.success(
          'Proof verified successfully on-chain! The proof is valid.',
          10
        );
        setVerified(true);
      } else {
        messageApi.error('Proof verification failed on-chain. The proof is invalid.');
        setVerified(false);
      }
    } catch (error: any) {
      console.error('Error verifying on-chain:', error);
      
      // Check if it's a revert (proof invalid or contract error)
      if (error.code === 'CALL_EXCEPTION' || error.reason || error.message.includes('revert')) {
        messageApi.error('Proof verification failed on-chain. The proof is invalid or contract call failed.');
      } else if (error.code === 'NETWORK_ERROR' || error.code === 'TIMEOUT') {
        messageApi.error('Network error. Please check your connection and try again.');
      } else {
        messageApi.error(`Verification failed: ${error.message || 'Unknown error'}`);
      }
      setVerified(false);
    } finally {
      setVerifyingOnChain(false);
    }
  };

  return (
    <>
      {contextHolder}
      <input
        type="file"
        id="puzzleFile"
        ref={puzzleFile}
        style={{ display: 'none' }}
        onChange={onFileSelected}
      />
      <input
        type="file"
        id="proofFile"
        ref={proofFile}
        style={{ display: 'none' }}
        onChange={onFileSelected}
      />
      <Row justify="space-between" align="middle" style={{ marginBottom: 20, position: 'relative' }}>
        <Col>
          <Typography.Title level={3} style={{ margin: 0 }}>VERIFY</Typography.Title>
        </Col>
        <Col>
          {account ? (
            <Row gutter={10} align="middle">
              <Col>
                <Tag color="green">Connected</Tag>
              </Col>
              <Col>
                <Typography.Text copyable={{ text: account }} style={{ fontSize: 12 }}>
                  {account.slice(0, 6)}...{account.slice(-4)}
                </Typography.Text>
              </Col>
              <Col>
                <Button size="small" onClick={disconnectWallet}>
                  Disconnect
                </Button>
              </Col>
            </Row>
          ) : (
            <Button
              type="primary"
              size="small"
              onClick={connectWallet}
              loading={isConnecting}
            >
              Connect Wallet
            </Button>
          )}
        </Col>
      </Row>
      <Spin spinning={verifying || verifyingOnChain} tip={verifyingOnChain ? "Verifying on-chain..." : "Proof verifying..."} size="large">
        <Card title="Puzzle">
          <PuzzleView puzzle={puzzle} />
          <Row gutter={20} justify="center" style={{ marginTop: 10 }}>
            <Col>
              <Button type="primary" onClick={onLoadPuzzle}>
                Load Puzzle
              </Button>
            </Col>
          </Row>
        </Card>
        <Card
          title={verified ? 'Proof - YOU SOLVED THE PUZZLE!' : 'Proof'}
          style={{ marginTop: 10 }}
        >
          <ProofView proof={proof} disabled={true} />
          <Row gutter={20} justify="center" style={{ marginTop: 10 }}>
            <Col>
              <Button type="primary" onClick={onLoadProof}>
                Load Proof
              </Button>
            </Col>
            <Col>
              <Button type="primary" onClick={onVerifyProof}>
                Verify Proof (Off-chain)
              </Button>
            </Col>
            <Col>
              <Button
                type="primary"
                onClick={onVerifyProofOnChain}
                disabled={!account || verifyingOnChain}
                loading={verifyingOnChain}
                style={{
                  backgroundColor: '#52c41a',
                  borderColor: '#52c41a',
                }}
                onMouseEnter={(e: React.MouseEvent<HTMLButtonElement>) => {
                  e.currentTarget.style.backgroundColor = '#73d13d';
                  e.currentTarget.style.borderColor = '#73d13d';
                }}
                onMouseLeave={(e: React.MouseEvent<HTMLButtonElement>) => {
                  e.currentTarget.style.backgroundColor = '#52c41a';
                  e.currentTarget.style.borderColor = '#52c41a';
                }}
              >
                Verify On-chain
              </Button>
            </Col>
          </Row>
        </Card>
      </Spin>
    </>
  );
}
