import { dbank } from "../../declarations/dbank";

async function refreshBalance() {
  const currentAmount = await dbank.CheckBalance();
  document.getElementById("value").innerText = currentAmount.toFixed(2);
}

window.addEventListener("load", refreshBalance);

document.querySelector("form").addEventListener("submit", async function (event) {
  event.preventDefault();

  const button = document.getElementById("submit-btn");
  const topUpAmount = parseFloat(document.getElementById("input-amount").value);
  const withdrawAmount = parseFloat(document.getElementById("withdrawal-amount").value);

  button.setAttribute("disabled", true);
  try {
    if (!isNaN(topUpAmount) && topUpAmount > 0) {
      await dbank.topUp(topUpAmount);
    }
    if (!isNaN(withdrawAmount) && withdrawAmount > 0) {
      await dbank.CutDown(withdrawAmount);
    }
    await refreshBalance();
  } finally {
    document.getElementById("input-amount").value="";
    document.getElementById("withdrawal-amount").value=""
    button.removeAttribute("disabled");

  }

  document.getElementById("input-amount").value = "";
  document.getElementById("withdrawal-amount").value = "";
});