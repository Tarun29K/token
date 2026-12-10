import React, { useState } from "react";
import { Principal } from "@dfinity/principal";
import { token } from "../../../declarations/token"

function Balance() {
  
  const [inputValue, setInputValue] = useState("");
  const [balanceNet, setBalanceNet] = useState("");
  const [cryptoSymbol, setCryptoSymbol] = useState("");
  const [isHidden, setHidden] = useState(true);

  async function handleClick() {
    console.log(inputValue);
    const principal = Principal.fromText(inputValue);
    const balance = await token.getBalance(principal);
    setBalanceNet(balance.toLocaleString());
    setCryptoSymbol(await token.getSymbol());
    setHidden(false);
  }


  return (
    <div className="window white">
      <label>Check account token balance:</label>
      <p>
        <input
          id="balance-principal-id"
          type="text"
          placeholder="Enter a Principal ID"
          value = {inputValue}
          onChange={(e) => setInputValue(e.target.value)}
        />
      </p>
      <p className="trade-buttons">
        <button
          id="btn-request-balance"
          onClick={handleClick}
        >
          Check Balance
        </button>
      </p>
      <p hidden={isHidden}>This account has a balance of {balanceNet} {cryptoSymbol}.</p>
    </div>
  );
}

export default Balance;
