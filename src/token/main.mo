import Principal "mo:base/Principal";
import HashMap "mo:base/HashMap";
import Debug "mo:base/Debug";
import Iter "mo:base/Iter";

actor Token {
    let owner: Principal = Principal.fromText("bth3p-qlqbz-35fvl-mnbcq-s3ge2-226um-c3cte-so62b-g5i4z-t2wae-rqe");
    let totalSupply: Nat = 1000000000;
    let symbol: Text = "TRON";

    private stable var balanceEntries : [(Principal, Nat)] = [];

    private var balances = HashMap.HashMap<Principal, Nat>(1, Principal.equal, Principal.hash);
    if(balances.size() < 1) {
        balances.put(owner, totalSupply);
    };
    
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
        };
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
        }; 
    };

    system func preupgrade() {
        balanceEntries := Iter.toArray(balances.entries());
    };

    system func postupgrade() {
        balances := HashMap.fromIter<Principal, Nat>(balanceEntries.vals(), 1, Principal.equal, Principal.hash);
        
        if(balances.size() < 1) {
            balances.put(owner, totalSupply);
        };            
    };
}