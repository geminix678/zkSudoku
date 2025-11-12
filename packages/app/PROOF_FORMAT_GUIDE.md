# Hướng dẫn Format Proof cho Solidity

## Cấu trúc `uint[2][2] calldata _pB`

### Định nghĩa trong Solidity

```solidity
uint[2][2] calldata _pB
```

Có nghĩa là:
- Array ngoài có **2 phần tử**
- Mỗi phần tử là array có **2 phần tử**
- Tổng cộng: **4 giá trị uint256**

### Thứ tự trong Solidity

```
_pB[0][0]  // Phần tử đầu tiên của array ngoài, phần tử đầu tiên của array trong
_pB[0][1]  // Phần tử đầu tiên của array ngoài, phần tử thứ hai của array trong
_pB[1][0]  // Phần tử thứ hai của array ngoài, phần tử đầu tiên của array trong
_pB[1][1]  // Phần tử thứ hai của array ngoài, phần tử thứ hai của array trong
```

### Format từ snarkjs

Từ `snarkjs.groth16.fullProve()`, proof object có format:

```javascript
proof = {
  pi_b: [
    ["x1", "y1"],  // Part 1 của G2 point
    ["x2", "y2"]   // Part 2 của G2 point
  ]
}
```

### Mapping sang Solidity

```javascript
// Format đúng (đã đảo thứ tự y, x):
_pB = [
  [pi_b[0][1], pi_b[0][0]],  // [y1, x1]
  [pi_b[1][1], pi_b[1][0]]   // [y2, x2]
]

// Tương đương với:
_pB = [
  ["y1", "x1"],
  ["y2", "x2"]
]
```

### Trong Contract Assembly

Trong contract `verifier.sol`, G2 point được load như sau:

```solidity
// B (G2 point - 4 giá trị uint256)
mstore(add(_pPairing, 64), calldataload(pB))        // _pB[0][0]
mstore(add(_pPairing, 96), calldataload(add(pB, 32)))   // _pB[0][1]
mstore(add(_pPairing, 128), calldataload(add(pB, 64)))  // _pB[1][0]
mstore(add(_pPairing, 160), calldataload(add(pB, 96)))  // _pB[1][1]
```

### Code hiện tại (ĐÚNG)

```typescript
// packages/app/src/utils/ProofFormatter.ts
export function formatProofForSolidity(proofData: ProofData): FormattedProof {
  return {
    _pA: [proofData.pi_a[0], proofData.pi_a[1]],
    _pB: [
      [proofData.pi_b[0][1], proofData.pi_b[0][0]],  // ✅ [y1, x1]
      [proofData.pi_b[1][1], proofData.pi_b[1][0]],  // ✅ [y2, x2]
    ],
    _pC: [proofData.pi_c[0], proofData.pi_c[1]],
  };
}
```

### Ví dụ cụ thể

Giả sử proof từ snarkjs:

```javascript
pi_b = [
  ["1111111111...", "2222222222..."],
  ["3333333333...", "4444444444..."]
]
```

Format cho Solidity (đã đảo thứ tự):

```javascript
_pB = [
  ["2222222222...", "1111111111..."],  // _pB[0] = [y1, x1]
  ["4444444444...", "3333333333..."]   // _pB[1] = [y2, x2]
]
```

Khi truyền vào contract:

```javascript
await verifierContract.verifyProof(
  _pA,  // uint[2]
  _pB,  // uint[2][2] = [[x1, y1], [x2, y2]]
  _pC,  // uint[2]
  _pubSignals  // uint[82]
);
```

### Tóm tắt

✅ **ĐÚNG (thứ tự y, x):**
```javascript
_pB = [
  [pi_b[0][1], pi_b[0][0]],  // [y1, x1]
  [pi_b[1][1], pi_b[1][0]]   // [y2, x2]
]
```

❌ **SAI:**
```javascript
// Thứ tự x, y (cũ)
_pB = [
  [pi_b[0][0], pi_b[0][1]],  // ❌ SAI - thứ tự x, y
  [pi_b[1][0], pi_b[1][1]]   // ❌ SAI
]

// Đảo ngược array ngoài
_pB = [
  [pi_b[1][1], pi_b[1][0]],  // ❌ SAI
  [pi_b[0][1], pi_b[0][0]]   // ❌ SAI
]

// Không flatten
_pB = [pi_b[0][1], pi_b[0][0], pi_b[1][1], pi_b[1][0]]  // ❌ SAI
```

### Lưu ý

1. **Thứ tự quan trọng**: Phải giữ đúng thứ tự `[y1, x1], [y2, x2]` (đã đảo so với snarkjs)
2. **G2 point**: Cần 4 giá trị uint256 để biểu diễn điểm trên G2 curve
3. **Format string**: Các giá trị từ snarkjs là string, ethers.js sẽ tự động convert sang BigNumber
4. **Đảo thứ tự**: Contract yêu cầu thứ tự `[y, x]` thay vì `[x, y]` từ snarkjs

