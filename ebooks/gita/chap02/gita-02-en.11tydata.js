const { generateHtml } = require('../../../scripts/spacer.js');
const Data = require('./gita-02.json');

module.exports = {
  spacerContent: generateHtml(Data, ["header", "summary_meaning"])
};
