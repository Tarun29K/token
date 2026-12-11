import Principal "mo:base/Principal";
import HashMap "mo:base/HashMap";
import Debug "mo:base/Debug";

actor Token {
    var owner: Principal = Principal.fromText("bth3p-qlqbz-35fvl-mnbcq-s3ge2-226um-c3cte-so62b-g5i4z-t2wae-rqe");
    var totalSupply: Nat = 1000000000;
    var symbol: Text = "TRON";

    var balances = HashMap.HashMap<Principal, Nat>(1, Principal.equal, Principal.hash);
    balances.put(owner, totalSupply);

    public query func getBalance(user: Principal) : async Nat {
        
        let balance: Nat = switch (balances.get(user)) {
            case null 0;
            case (?result) result;
        };

        return balance;
    };

    public query func getSymbol() : async Text {
        return symbol;
    };

    public shared(msg) func payOut() : async Text {
        //Debug.print(debug_show(msg.caller));
        let currUser = msg.caller;
        if(balances.get(currUser) == null) {
            let amount = 10000;
            let result = await transfer(currUser, amount);
            return "Success! Tokens claimed!";
        } else {
            return "Uh-Uh, no more free stuff!";
        }
    };

    public shared(msg) func transfer(recipient: Principal, amount: Nat) : async Text {
        //let id = await payOut();
        let currUser = msg.caller;
        let currUserBalance = await getBalance(currUser);

        if(currUserBalance > amount) {
            let netBalanceSender : Nat = currUserBalance - amount;
            balances.put(currUser, netBalanceSender);

            let recipientBalance = await getBalance(recipient);
            let netBalanceRecipient : Nat = recipientBalance + amount;
            balances.put(recipient, netBalanceRecipient);

            return "Success!";

        } else {
            return "Nuh-uh, not nuff coins!";
        }
        
    };
}