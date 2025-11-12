/**
 * Format proof từ snarkjs format sang Solidity format
 */
export interface ProofData {
  pi_a: string[];
  pi_b: string[][];
  pi_c: string[];
  protocol: string;
  curve: string;
}

export interface FormattedProof {
  _pA: [string, string];
  _pB: [[string, string], [string, string]];
  _pC: [string, string];
}

/**
 * Format proof object từ snarkjs sang format cho Solidity contract
 * @param proofData - Proof object từ snarkjs
 * @returns Formatted proof cho Solidity
 */
export function formatProofForSolidity(proofData: ProofData): FormattedProof {
  return {
    _pA: [proofData.pi_a[0], proofData.pi_a[1]],
    _pB: [
      [proofData.pi_b[0][1], proofData.pi_b[0][0]],  // [y1, x1]
      [proofData.pi_b[1][1], proofData.pi_b[1][0]],  // [y2, x2]
    ],
    _pC: [proofData.pi_c[0], proofData.pi_c[1]],
  };
}

/**
 * Format public signals cho Solidity
 * @param outputSignal - Output signal (thường là '1')
 * @param puzzle - Puzzle values (81 số)
 * @returns Formatted public signals array (82 giá trị)
 */
export function formatPublicSignalsForSolidity(
  outputSignal: string,
  puzzle: number[]
): string[] {
  return [outputSignal, ...puzzle.map((val) => val.toString())];
}

