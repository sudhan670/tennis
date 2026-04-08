import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["p1", "p2"]

  submitForm(event) {
    const p1 = this.p1Target.value
    const p2 = this.p2Target.value
    

    if (p1 && p2 && p1 === p2) {
      event.preventDefault();
      alert("Both players cannot be the same!")
    }
  }
}