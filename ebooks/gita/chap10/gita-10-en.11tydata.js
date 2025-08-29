const { generateHtml } = require('../../../scripts/spacer.js');
const Data = require('./gita-10.json');

module.exports = {
  spacerContent: generateHtml(Data, ["header", "summary_meaning"])
};
