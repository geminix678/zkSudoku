# Hướng dẫn thiết lập On-chain Verification

## Bước 1: Cập nhật Contract Address

1. Mở file `packages/app/src/constants/ContractConstants.ts`
2. Thay thế `VERIFIER_CONTRACT_ADDRESS` bằng địa chỉ contract thực tế của bạn:

```typescript
export const VERIFIER_CONTRACT_ADDRESS = '0xYourContractAddressHere';
```

## Bước 2: Kiểm tra Contract đã deploy

Đảm bảo contract `Groth16Verifier` đã được deploy trên Sepolia testnet và có địa chỉ hợp lệ.

## Bước 3: Sử dụng

1. **Kết nối ví:**
   - Click nút "Connect Wallet (MetaMask)"
   - Chọn tài khoản trong MetaMask
   - Đảm bảo đang ở mạng Sepolia testnet

2. **Load Puzzle và Proof:**
   - Load puzzle từ file JSON
   - Load proof từ file JSON

3. **Xác minh On-chain:**
   - Click nút "Verify On-chain"
   - Xác nhận transaction trong MetaMask
   - Đợi transaction được confirm
   - Kết quả sẽ hiển thị transaction hash nếu thành công

## Lưu ý

- Cần có Sepolia ETH trong ví để trả gas fee
- Gas cost khoảng 500k-600k gas cho mỗi lần verify
- Đảm bảo MetaMask đã cài đặt và unlock
- Network phải là Sepolia testnet (Chain ID: 11155111)

## Troubleshooting

### Lỗi "Contract address not configured"
- Kiểm tra đã cập nhật `VERIFIER_CONTRACT_ADDRESS` chưa

### Lỗi "Insufficient funds"
- Cần thêm Sepolia ETH vào ví
- Có thể lấy Sepolia ETH từ faucet: https://sepoliafaucet.com/

### Lỗi "Please switch to Sepolia testnet"
- Chuyển network trong MetaMask sang Sepolia
- Hoặc thêm Sepolia network nếu chưa có

### Lỗi "Proof verification failed on-chain"
- Proof không hợp lệ
- Kiểm tra lại puzzle và proof đã match chưa
- Thử verify off-chain trước để kiểm tra

