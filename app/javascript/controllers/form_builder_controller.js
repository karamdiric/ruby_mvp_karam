import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["fieldsContainer", "fieldTemplate"]

  connect() {
  }

  addField(event) {
    event.preventDefault()

    const template = this.fieldTemplateTarget
    const content = template.content.cloneNode(true)
    const html = content.querySelector('.field-item').outerHTML
    const newHtml = html.replace(/NEW_RECORD/g, new Date().getTime())

    this.fieldsContainerTarget.insertAdjacentHTML('beforeend', newHtml)
  }

  removeField(event) {
    event.preventDefault()

    const fieldItem = event.target.closest('.field-item')
    const destroyInput = fieldItem.querySelector('input[name*="_destroy"]')

    if (destroyInput) {
      destroyInput.value = '1'
      fieldItem.style.display = 'none'
    } else {
      fieldItem.remove()
    }
  }

  addOption(event) {
    event.preventDefault()

    const fieldItem = event.target.closest('.field-item')
    const optionsContainer = fieldItem.querySelector('.field-options-container')
    const template = fieldItem.querySelector('.option-template')
    const content = template.content.cloneNode(true)
    const html = content.querySelector('.option-item').outerHTML
    const newHtml = html.replace(/NEW_OPTION/g, new Date().getTime())

    optionsContainer.insertAdjacentHTML('beforeend', newHtml)
  }

  removeOption(event) {
    event.preventDefault()

    const optionItem = event.target.closest('.option-item')
    const destroyInput = optionItem.querySelector('input[name*="_destroy"]')

    if (destroyInput) {
      destroyInput.value = '1'
      optionItem.style.display = 'none'
    } else {
      optionItem.remove()
    }
  }

  toggleOptions(event) {
    const fieldItem = event.target.closest('.field-item')
    const optionsSection = fieldItem.querySelector('.options-section')

    if (event.target.value === 'select') {
      optionsSection.style.display = 'block'
      // Enable all inputs in options section
      optionsSection.querySelectorAll('input').forEach(input => {
        input.disabled = false
      })
    } else {
      optionsSection.style.display = 'none'
      // Disable all inputs in options section to prevent validation
      optionsSection.querySelectorAll('input:not([type="hidden"])').forEach(input => {
        input.disabled = true
      })
    }
  }
}
