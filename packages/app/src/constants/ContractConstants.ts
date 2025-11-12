// Contract address trên Sepolia testnet
// TODO: Thay thế bằng contract address thực tế của bạn
export const VERIFIER_CONTRACT_ADDRESS = '0x0CB63380202daf028648FD41291C228Ec9981bC0';

// Sepolia testnet chain ID
export const SEPOLIA_CHAIN_ID = 11155111;

// Verifier contract ABI (chỉ cần hàm verifyProof)
export const VERIFIER_ABI = [
  {
    inputs: [
      {
        internalType: 'uint256[2]',
        name: '_pA',
        type: 'uint256[2]',
      },
      {
        internalType: 'uint256[2][2]',
        name: '_pB',
        type: 'uint256[2][2]',
      },
      {
        internalType: 'uint256[2]',
        name: '_pC',
        type: 'uint256[2]',
      },
      {
        internalType: 'uint256[82]',
        name: '_pubSignals',
        type: 'uint256[82]',
      },
    ],
    name: 'verifyProof',
    outputs: [
      {
        internalType: 'bool',
        name: '',
        type: 'bool',
      },
    ],
    stateMutability: 'view',
    type: 'function',
  },
] as const;

