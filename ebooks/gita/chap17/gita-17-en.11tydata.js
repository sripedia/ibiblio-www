const { generateHtml } = require('../../../scripts/spacer.js');
const Data = require('./gita-17.json');

module.exports = {
  spacerContent: generateHtml(Data, ["header", "summary_meaning"])
};
