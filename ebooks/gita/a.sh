for NUM in \
 01 \
 02 \
 03 \
 04 \
 05 \
 06 \
 07 \
 08 \
 09 \
 10 \
 11 \
 12 \
 13 \
 14 \
 15 \
 16 \
 17 \
 18
do 
cat <<EOF >chap${NUM}/gita-${NUM}-en.njk
---
layout: ebooks/gita/page-en.njk
site: Sripedia
permalink: /ebooks/gita/chap${NUM}/en.html
title: "Chap ${NUM} en"
templateEngineOverride: njk
---

{{ spacerContent | safe }}
EOF

cat <<EOF >chap${NUM}/gita-${NUM}-en.11tydata.js
const { generateHtml } = require('../../../scripts/spacer.js');
const Data = require('./gita-${NUM}.json');

module.exports = {
  spacerContent: generateHtml(Data, ["header", "summary_meaning"])
};
EOF

cat <<EOF >chap${NUM}/gita-${NUM}-ww.njk
---
layout: ebooks/gita/page-ww.njk
site: Sripedia
permalink: /ebooks/gita/chap${NUM}/ww.html
title: "Chap ${NUM} word for word"
templateEngineOverride: njk
---

{{ spacerContent | safe }}
EOF

cat <<EOF >chap${NUM}/gita-${NUM}-ww.11tydata.js
const { generateHtml } = require('../../../scripts/spacer.js');
const Data = require('./gita-${NUM}.json');

module.exports = {
  spacerContent: generateHtml(Data, ["header", "lines"])
};

EOF

done
