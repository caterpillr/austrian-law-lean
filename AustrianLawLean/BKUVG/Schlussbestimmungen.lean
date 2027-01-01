import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schlussbestimmungen: BVAEB, Zustimmungsrechte, Fristen, Impfung, Reformfonds, Sonderwochengeld und Inkrafttreten (§§ 168a bis 298)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, B-KUVG (Gesetzesnummer `10008215`): § 168a (`NOR40211642`), § 168b (`NOR40211643`), § 168c (`NOR40261484`), § 168d (`NOR40211645`), § 175 (`NOR12116115`), § 177 (`NOR12116117`), § 178 (`NOR12116118`), § 179 (`NOR12116119`), § 180 (`NOR12116120`), § 183 (`NOR12116124`), § 184 (`NOR40016217`), § 185 (`NOR12116126`), § 186 (`NOR12116127`), § 188 (`NOR12116129`), § 189 (`NOR12116099`), § 191 (`NOR12117813`), § 192 (`NOR40023309`), § 193 (`NOR40027235`), § 194 (`NOR40062254`), § 195 (`NOR40016207`), § 196 (`NOR40017986`), § 197 (`NOR40016208`), § 198 (`NOR40062268`), § 198a (`NOR40021539`), § 199 (`NOR40021345`), § 201 (`NOR40027237`), § 202 (`NOR40023310`), § 203 (`NOR40062257`), § 205 (`NOR40034096`), § 206 (`NOR40037338`), § 206a (`NOR40050225`), § 207 (`NOR40043435`), § 208 (`NOR40050226`), § 209 (`NOR40050227`), § 210 (`NOR40062258`), § 211 (`NOR40094925`), § 212 (`NOR40094926`), § 213 (`NOR40066237`), § 214 (`NOR40071330`), § 215 (`NOR40080842`), § 216 (`NOR40088227`), § 218 (`NOR40150984`), § 219 (`NOR40102085`), § 220 (`NOR40110468`), § 222 (`NOR40106827`), § 222 (`NOR40114680`), § 223 (`NOR40114686`), § 225 (`NOR40123310`), § 226 (`NOR40120579`), § 227 (`NOR40123313`), § 228 (`NOR40125168`), § 229 (`NOR40134488`), § 230 (`NOR40161889`), § 231 (`NOR40146689`), § 233 (`NOR40151918`), § 234 (`NOR40153354`), § 235 (`NOR40150985`), § 236 (`NOR40151017`), § 237 (`NOR40154148`), § 238 (`NOR40167916`), § 239 (`NOR40161896`), § 240 (`NOR40167917`), § 241 (`NOR40178559`), § 242 (`NOR40174446`), § 243 (`NOR40174447`), § 244 (`NOR40176681`), § 245 (`NOR40178560`), § 246 (`NOR40178561`), § 247 (`NOR40182404`), § 248 (`NOR40190430`), § 249 (`NOR40190432`), § 250 (`NOR40196080`), § 251 (`NOR40196081`), § 252 (`NOR40206263`), § 253 (`NOR40206257`), § 254 (`NOR40206264`), § 255 (`NOR40276459`), § 256 (`NOR40211649`), § 257 (`NOR40233135`), § 260 (`NOR40223612`), § 262 (`NOR40226700`), § 263 (`NOR40269491`), § 264 (`NOR40230088`), § 265 (`NOR40241559`), § 266 (`NOR40232065`), § 267 (`NOR40233137`), § 268 (`NOR40233453`), § 269 (`NOR40234369`), § 270 (`NOR40235440`), § 271 (`NOR40238069`), § 272 (`NOR40239426`), § 274 (`NOR40242803`), § 277 (`NOR40242811`), § 278 (`NOR40243383`), § 279 (`NOR40249286`), § 280 (`NOR40249287`), § 281 (`NOR40247782`), § 282 (`NOR40249288`), § 283 (`NOR40247785`), § 284 (`NOR40269489`), § 285 (`NOR40257495`), § 286 (`NOR40260649`), § 287 (`NOR40261485`), § 288 (`NOR40262639`), § 289 (`NOR40262645`), § 290 (`NOR40264458`), § 291 (`NOR40264460`), § 292 (`NOR40269492`), § 293 (`NOR40269767`), § 294 (`NOR40271036`), § 295 (`NOR40275102`), § 296 (`NOR40276460`), § 297 (`NOR40276461`), § 298 (`NOR40280111`), Art. 2 (`NOR12161169`), Art. 2 (`NOR12161171`), Art. 2 (`NOR12161172`), Art. 2 (`NOR12161174`), Art. 2 (`NOR12161187`), Art. 3 (`NOR12161178`), Art. 3 (`NOR12161181`), Art. 3 (`NOR12161183`), Art. 3 (`NOR12161190`), Art. 3 (`NOR12161188`), Art. 4 (`NOR12161167`), Art. 10 (`NOR12161193`), Art. 34 (`NOR12161196`), Art. 79 (`NOR40114681`). BGBl. I Nr. 145 bis 149/2026 ändern diese Bestimmungen nicht.

Zitate:
* **§ 245 Abs 2:** „Auf Immobilienfonds, in die vor dem 1. Jänner 2016 veranlagt worden ist, ist § 152 in der am 31. Dezember 2015 geltenden Fassung weiterhin anzuwenden.“
* **§ 255 Abs 4 Satz 1:** „Die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau ist ab 1. Jänner 2020 für das Leistungsrecht der nach § 1 Z 31 und 32 in der Unfallversicherung Versicherten zuständig und übernimmt ab diesem Zeitpunkt den einschlägigen Rentenstock von der bislang zuständigen Allgemeinen Unfallversicherungsanstalt.“
* **§ 255 Abs 4 Satz 3:** „Soweit sich auf Grund der Übernahme dieses Rentenstockes abzüglich der für die genannten Versicherten erzielten Beitragseinnahmen ein Abgang im Rechnungskreis Unfallversicherung für die nach § 1 Abs. 1 Z 25 bis 28, 31 bis 33, 34 lit. a und b sowie 35 und 37 pflichtversicherten Personen ergibt, ist dieser aus dem Rechnungskreis Unfallversicherung der nach § 1 Abs. 1 Z 1 bis 6, 8 bis 11, 13, 14 lit. a, 15 bis 17, 19 sowie 21 bis 23 versicherten Personen auszugleichen.“
* **§ 255 Abs 4a Satz 1:** „Zum 1. Jänner 2020 noch nicht rechtskräftig abgeschlossene Verfahren aus Anlass eines vermeintlichen Arbeitsunfalles oder einer vermeintlichen Berufskrankheit eines nunmehr nach § 1 Z 31 und 32 in der Unfallversicherung Versicherten fallen mit 1. Jänner 2020 ausnahmslos in die Zuständigkeit der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau.“
* **§ 255 Abs 7 Satz 1:** „In folgenden Angelegenheiten ist bis zum 31. Dezember 2024 die Zustimmung des von der Verkehrs- und Dienstleistungsgewerkschaft entsandten stimmberechtigten Mitgliedes erforderlich:“
* **§ 255 Abs 9:** „Sozialversicherungsbedienstete, die sich am 31. Dezember 2018 in einem aufrechten Dienstverhältnis befanden, dürfen dienstgeberseitig nicht aus dem Grund der Organisationsänderungen durch das Bundesgesetz BGBl. I Nr. 100/2018 gekündigt werden.“
* **§ 255 Abs 10:** „Abweichend von § 63 Abs. 4 ist von den nach § 1 Abs. 1 Z 37 Versicherten, die am 31. Dezember 2019 bei der Betriebskrankenkasse der Wiener Linien versichert sind, bis zum 31. Dezember 2024 ein Behandlungsbeitrag nicht zu entrichten.“
* **§ 263 Abs 1:** „Die im niedergelassenen Bereich tätigen Ärztinnen und Ärzte, Gruppenpraxen bzw. Primärversorgungseinheiten sowie die selbständigen Ambulatorien sind berechtigt, Impfungen gegen SARS-CoV-2 mit dem vom Bund zur Verfügung gestellten und finanzierten Impfstoff auf Rechnung der Versicherungsanstalt durchzuführen.“
* **§ 263 Abs 2 Satz 1:** „Die Versicherungsanstalt hat für die Durchführung der Impfung samt Aufklärung und Dokumentation ein pauschales Honorar in Höhe von 15 Euro zu bezahlen.“
* **§ 263 Abs 2 Satz 2:** „Zuzahlungen der Patientinnen und Patienten sind unzulässig.“
* **§ 263 Abs 2 Satz 3:** „Der Bund hat der Versicherungsanstalt die ausgewiesenen tatsächlichen Kosten für das Honorar aus COVID-19-Mitteln zu ersetzen.“
* **§ 263 Abs 3:** „Abs. 2 gilt auch für Impfungen, die von einer durch ein Bundesland oder eine Gemeinde eingerichteten öffentlichen Impfstelle durchgeführt wurden.“
* **§ 284 Abs 5 Satz 2:** „In begründeten Fällen, insbesondere wenn die erforderlichen Unterlagen und Nachweise aus sachlichen Gründen nicht rechtzeitig beigebracht werden können, kann diese Frist auf Antrag durch den/die Bundesminister/in für Soziales, Gesundheit, Pflege und Konsumentenschutz unter Angabe einer neuen Frist verlängert werden.“
* **§ 288 Abs 1:** „Die §§ 1 Abs. 1 Z 39 und 40, 3 Z 1, 5 Abs. 1 Z 9 und 10, 6 Abs. 1 Z 8 und 9 sowie 84 Abs. 1, Abs. 4 und Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 64/2024 treten rückwirkend mit 1. September 2022 in Kraft und sind anzuwenden, wenn der in § 120 Z 3 festgelegte Zeitpunkt nach Ablauf des 31. August 2022 eintrat.“
* **§ 288 Abs 2 Satz 2:** „Besteht ein rückwirkender Anspruch auf Sonderwochengeld für Zeiträume, in welchen das Entgelt nach § 14 Abs. 2 MSchG oder vergleichbaren österreichischen Rechtsvorschriften fortgezahlt wurde, so ruht das Sonderwochengeld.“
* **§ 292 Abs 2:** „§ 263 samt Überschrift tritt mit 31. März 2027 außer Kraft.“
* **§ 292 Abs 4 Satz 1:** „Die Neuentsendung sämtlicher Versicherungsvertreter/innen hat bis zum Ablauf des 30. September 2025 zu erfolgen.“
* **§ 292 Abs 4 Satz 2:** „Die Amtsdauer dieser Verwaltungskörper beginnt mit 1. Oktober 2025 und endet abweichend von § 137 mit 31. Dezember 2029.“
* **§ 292 Abs 6 Satz 1:** „In folgenden Angelegenheiten ist bis zum 31. Dezember 2029 die Zustimmung der von der Verkehrs- und Dienstleistungsgewerkschaft entsandten stimmberechtigten Versicherungsvertreter/innen erforderlich:“
* **§ 297 Abs 3:** „§ 136 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 14/2026 ist auf Geldstrafen anzuwenden, die nach dem 1. Jänner 2026 mit rechtskräftiger Entscheidung im Verwaltungsstrafverfahren verhängt wurden.“
* **§ 266 Abs 3:** „§ 90 Abs. 1b in der Fassung der Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2021 ist auf jene Versicherungsfälle anzuwenden, die vom 11. März 2020 bis 31. März 2021 eingetreten sind.“
* **§ 291:** „§ 90 Abs. 1a und 1b in der Fassung des Bundesgesetzes BGBl. I Nr. 110/2024 tritt mit 1. Jänner 2025 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Übergangs- und Schlussbestimmungen.

## Spannungen

**Reine Wortlautfragen**
* § 255 Abs 4 Satz 1 und Abs 4a nennen „§ 1 Z 31 und 32“ ohne Absatz; das Modell liest § 1 Abs 1.
* § 292 Abs 2 lässt § 263 „mit 31. März 2027“ außer Kraft treten, das RIS führt ihn bis 30. März 2027; der 31. März 2027 bleibt offen.
* § 292 Abs 6 gibt nur ein Ende (31. Dezember 2029) an; den Beginn bestimmt das Modell nicht und lässt Jänner bis September 2025 offen.
* § 257 Satz 1 bis 5 sind wegen einer nicht durchführbaren Novellenanweisung im RIS nur in der Anmerkung berichtigt (31. März 2021 statt 31. Dezember 2020).

## Befunde

* **Die Impfregel endet mit März 2027** (`bkuvg_impfung_263`).
* **Kostenersatzunterlagen für 2025 sind bis Ende 2026 vorzulegen gewesen** (`bkuvg_vorlage_kostenersatz`).

## Annahmen

* Dass eine Person in den Kreis eines Absatzes fällt (etwa frühere Versicherte der Versicherungsanstalt für Eisenbahnen und Bergbau), ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert p175: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p177: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p178: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p179: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p180: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p183: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p185: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p186: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p188: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p189: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p191: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p184: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2. SRÄG 1996; Abs 5 bis 7 betreffen Krankenanstaltenverträge und Beiträge bis 2000)
* @nicht-modelliert p192: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p193: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p195: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p196: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p197: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p198: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p198a: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p199: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p201: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p202: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (1999 bis 2001; Übergang auf Euro, Geburten und Verfahren damals)
* @nicht-modelliert p194/abs1: Geringfügigkeitsgrenze für die Zeit bis 1. Jänner 2006; verbraucht
* @nicht-modelliert p194/abs2: Geringfügigkeitsgrenze für die Zeit bis 1. Jänner 2006; verbraucht
* @nicht-modelliert p203: Ausnahme für geringfügige Entgelte bis 31. Dezember 2005, Barzahlungen 2002 und Verträge 2002; verbraucht
* @nicht-modelliert p205: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p206: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p206a: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p207: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p208: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p209: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p210: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2002 bis 2004, Beitragssätze und Bestellungen)
* @nicht-modelliert p211: Inkrafttreten und abweichende Beitragssätze für das Jahr 2005 (Pensionsbezieher nach § 1 Abs 1 Z 7, 12 und 14 lit b); das Beitragsjahr ist abgeschlossen
* @nicht-modelliert p212: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p213: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p214: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p215: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p216: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p218: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p219: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p220: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p222@NOR40106827/abs1: Inkrafttreten von § 24 in der Fassung 2009
* @nicht-modelliert p222@NOR40106827/abs2: Für Mitglieder des Europäischen Parlaments nach § 23 des Bundesbezügegesetzes gilt § 24 in der bis 13. Juli 2009 geltenden Fassung weiter; diese alte Fassung rechnet das Modell nicht, für diese Personen ist die Rechnung zu § 24 daher nicht maßgebend
* @nicht-modelliert p222@NOR40114680: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p223: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p225: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p226: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2007 bis 2010; § 219 Anpassung 2009, § 222 auch Mitglieder des Europäischen Parlaments)
* @nicht-modelliert p227: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p228: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p229: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p230: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p231: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p233: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p234: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p235: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p236: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p237: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p238: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p239: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p240: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p241: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p242: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p243: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p244: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p246: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p247: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p248: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p249: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p250: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p251: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p252: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p253: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p254: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2011 bis 2018; darunter die Einmalzahlung 2017 (§ 248 Abs 2) und der Verordnungsauftrag zu ausländischen Renten (§ 227 Abs 2)
* @nicht-modelliert p245/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p255/abs1: Inkrafttreten und Außerkrafttreten der SV-Organisationsreform und Beitragserstattung für Zeiten vor 2019 (alter § 24b); verbraucht
* @nicht-modelliert p255/abs1a: Inkrafttreten und Außerkrafttreten der SV-Organisationsreform und Beitragserstattung für Zeiten vor 2019 (alter § 24b); verbraucht
* @nicht-modelliert p255/abs1b: Inkrafttreten und Außerkrafttreten der SV-Organisationsreform und Beitragserstattung für Zeiten vor 2019 (alter § 24b); verbraucht
* @nicht-modelliert p255/abs2: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs3: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs4/satz2: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs4a/satz2: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs6: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs7a: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs8: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p255/abs11: Weitergelten alter Verträge und Satzungen bis zur neuen Satzung, Datenaustausch zwischen Trägern, Besetzung der Verwaltungskörper, Dienstrecht leitender Bediensteter und Übergang 2019; Organisationsrecht ohne eigene Rechtsfolge für Versicherte
* @nicht-modelliert p256: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (§ 257: COVID-19-Regel zu § 90 Abs 1a und 1b; die Anwendbarkeit steckt in der Fassungsweiche dieses Moduls)
* @nicht-modelliert p257: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (§ 257: COVID-19-Regel zu § 90 Abs 1a und 1b; die Anwendbarkeit steckt in der Fassungsweiche dieses Moduls)
* @nicht-modelliert p260: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p262: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p264: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p265: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p267: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p268: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p269: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p270: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p271: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p272: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p274: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p277: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p278: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p279: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p280: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p281: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p282: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p283: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novellen 2020 bis 2023, vor allem befristete COVID-19-Regeln (alle abgelaufen) und Nachweise der Verwaltungskörper
* @nicht-modelliert p266/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p266/abs1/satz1: Einleitung des Inkrafttretens
* @nicht-modelliert p284/abs1: Inkrafttreten und Außerkrafttreten der COVID-19-Regeln 2023 bis 2025; abgelaufen
* @nicht-modelliert p284/abs2: Inkrafttreten und Außerkrafttreten der COVID-19-Regeln 2023 bis 2025; abgelaufen
* @nicht-modelliert p284/abs3: Inkrafttreten und Außerkrafttreten der COVID-19-Regeln 2023 bis 2025; abgelaufen
* @nicht-modelliert p284/abs4: Inkrafttreten und Außerkrafttreten der COVID-19-Regeln 2023 bis 2025; abgelaufen
* @nicht-modelliert p285: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2024; §§ 261 und 261c außer Kraft)
* @nicht-modelliert p286: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2024; §§ 261 und 261c außer Kraft)
* @nicht-modelliert p287: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2024; §§ 261 und 261c außer Kraft)
* @nicht-modelliert p289: Inkrafttreten 2024 (§ 74 Abs 4 ab 1. September 2024 steht bei der Krankenversicherung)
* @nicht-modelliert p290: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (44. Novelle)
* @nicht-modelliert p292/abs1: Inkrafttreten 2025, Rezeptgebühr 2026 ohne Vervielfachung (bei den Krankenversicherungswerten), beratender Vertreter bis 2029 und Ergänzungszulagebezieher 2025; verbraucht oder dort gerechnet
* @nicht-modelliert p292/abs3: Inkrafttreten 2025, Rezeptgebühr 2026 ohne Vervielfachung (bei den Krankenversicherungswerten), beratender Vertreter bis 2029 und Ergänzungszulagebezieher 2025; verbraucht oder dort gerechnet
* @nicht-modelliert p292/abs5: Ein zusätzlicher Versicherungsvertreter mit beratender Stimme im Verwaltungsrat bis 31. Dezember 2029; er stimmt nicht mit, auf Ansprüche wirkt das nicht
* @nicht-modelliert p292/abs8: Inkrafttreten 2025, Rezeptgebühr 2026 ohne Vervielfachung (bei den Krankenversicherungswerten), beratender Vertreter bis 2029 und Ergänzungszulagebezieher 2025; verbraucht oder dort gerechnet
* @nicht-modelliert p293: Inkrafttreten und Ruhen der Anpassung 2026 bis 2028 (§ 293 Abs 2 und § 298 rechnet die Anpassung bei der Sonderregel zu § 85b)
* @nicht-modelliert p294: Inkrafttreten des neuen Titels und des § 136 mit 1. September 2025
* @nicht-modelliert p298: Inkrafttreten und Ruhen der Anpassung 2026 bis 2028 (§ 293 Abs 2 und § 298 rechnet die Anpassung bei der Sonderregel zu § 85b)
* @nicht-modelliert p296: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2025 und 2026; § 297 Abs 2 hebt § 1 Abs 1 Z 16 auf, siehe Pflichtversicherung)
* @nicht-modelliert p297/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2025 und 2026; § 297 Abs 2 hebt § 1 Abs 1 Z 16 auf, siehe Pflichtversicherung)
* @nicht-modelliert p297/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (2025 und 2026; § 297 Abs 2 hebt § 1 Abs 1 Z 16 auf, siehe Pflichtversicherung)
* @nicht-modelliert p168a: Zusammenführung zur BVAEB 2019 und Überleitungsausschuss; Rechtsnachfolge mit 1. Jänner 2020 (§ 168a Abs 2), sonst verbraucht
* @nicht-modelliert p168b: Zusammenführung zur BVAEB 2019 und Überleitungsausschuss; Rechtsnachfolge mit 1. Jänner 2020 (§ 168a Abs 2), sonst verbraucht
* @nicht-modelliert p168c: Zusammenführung zur BVAEB 2019 und Überleitungsausschuss; Rechtsnachfolge mit 1. Jänner 2020 (§ 168a Abs 2), sonst verbraucht
* @nicht-modelliert p168d: Zusammenführung zur BVAEB 2019 und Überleitungsausschuss; Rechtsnachfolge mit 1. Jänner 2020 (§ 168a Abs 2), sonst verbraucht
* @nicht-modelliert art2@NOR12161169: Übergang zu den Novellen 1969 bis 1983: Vertragskündigungen, Meldungen, Verzugszinsen und Geltung für frühere Versicherungsfälle ohne eigene Bedingung für heutige Ansprüche; verbraucht
* @nicht-modelliert art2@NOR12161171: Übergang zu den Novellen 1969 bis 1983: Vertragskündigungen, Meldungen, Verzugszinsen und Geltung für frühere Versicherungsfälle ohne eigene Bedingung für heutige Ansprüche; verbraucht
* @nicht-modelliert art2@NOR12161172: Übergang zu den Novellen 1969 bis 1983: Vertragskündigungen, Meldungen, Verzugszinsen und Geltung für frühere Versicherungsfälle ohne eigene Bedingung für heutige Ansprüche; verbraucht
* @nicht-modelliert art2@NOR12161174: Übergang zu den Novellen 1969 bis 1983: Vertragskündigungen, Meldungen, Verzugszinsen und Geltung für frühere Versicherungsfälle ohne eigene Bedingung für heutige Ansprüche; verbraucht
* @nicht-modelliert art2@NOR12161187: Übergang zu den Novellen 1969 bis 1983: Vertragskündigungen, Meldungen, Verzugszinsen und Geltung für frühere Versicherungsfälle ohne eigene Bedingung für heutige Ansprüche; verbraucht
* @nicht-modelliert art3@NOR12161178: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art3@NOR12161181: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art3@NOR12161183: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art3@NOR12161190: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art3@NOR12161188: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art4: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art10: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art34: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht
* @nicht-modelliert art79: Beitragssätze, Rücklagenzuführung und Sonderbeiträge für einzelne Jahre 1968 bis 1988, Exekutionsrecht 1992 und Inkrafttreten fremder Gesetze; verbraucht

Mutationsprüfung (1. Jänner 2027): Alle gültigen Mutanten sind durch die Sätze getötet; die Hilfsfunktion `t` hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 168a bis 298 B-KUVG (BVAEB, Fristen, Zustimmungsrechte, Impfung, Reformfonds, Inkrafttreten) | `bkuvg_zustimmung_vida`, `bkuvg_impfung_263`, `bkuvg_vorlage_kostenersatz`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.Schlussbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

private def t (d : Datum) : Nat := d.toTag

/-! ## Versicherungsanstalt ab 2020: Zuständigkeit, Rechnungskreis (§ 255 Abs 4, 4a) -/

/-- § 255 Abs 4 Satz 1 und Abs 4a Satz 1: Für die nach § 1 Z 31 und 32 in der Unfallversicherung Versicherten ist ab 1. Jänner 2020 die BVAEB zuständig, auch für damals noch nicht rechtskräftig
    abgeschlossene Verfahren. Das Gesetz schreibt „§ 1 Z 31 und 32“ ohne Absatz (Lesart: § 1 Abs 1). Für frühere Tage sagt er nichts (`offen`).
    @key 10008215/p255/abs4/satz1
    @key 10008215/p255/abs4a/satz1 -/
def bvaebZustaendigZ31Z32 (tag : Datum) : Wertung := if t ⟨2020, 1, 1⟩ ≤ t tag then ja else offen

/-- § 255 Abs 4 Satz 3: Der Abgang im Rechnungskreis Unfallversicherung aus der Übernahme des Rentenstocks (Aufwand abzüglich Beitragseinnahmen, Cent) wird aus dem Rechnungskreis der anderen
    Gruppen ausgeglichen; ein Überschuss ist kein Abgang.
    @key 10008215/p255/abs4/satz3 -/
def abgangsAusgleich (aufwandRentenstock beitragseinnahmen : Nat) : Nat := aufwandRentenstock - beitragseinnahmen

theorem bkuvg_rentenstock_2020 :
    bvaebZustaendigZ31Z32 ⟨2020, 1, 1⟩ = ja ∧ bvaebZustaendigZ31Z32 ⟨2019, 12, 31⟩ = offen ∧
    abgangsAusgleich 900000 600000 = 300000 ∧ abgangsAusgleich 500000 600000 = 0 := by decide +kernel

/-! ## Beschäftigte der Sozialversicherung und Wiener Linien (§ 255 Abs 9, 10) -/

/-- § 255 Abs 9: Darf der Dienstgeber einen Sozialversicherungsbediensteten, der am 31. Dezember 2018 in aufrechtem Dienstverhältnis stand, wegen der Organisationsänderungen des BGBl. I Nr.
    100/2018 kündigen? Nein. Ohne eine der zwei Bedingungen sagt der Absatz nichts (`offen`).
    @key 10008215/p255/abs9 -/
def kuendigungWegenReform255 (dienstverhaeltnisAm31Dezember2018 wegenOrganisationsaenderung : Bool) : Wertung :=
  if dienstverhaeltnisAm31Dezember2018 && wegenOrganisationsaenderung then nein else offen

/-- § 255 Abs 10: Ist für einen nach § 1 Abs 1 Z 37 Versicherten, der am 31. Dezember 2019 bei der Betriebskrankenkasse der Wiener Linien versichert war, ein Behandlungsbeitrag (§ 63 Abs 4) zu
    entrichten? Bis 31. Dezember 2024 nein; danach gilt die allgemeine Regel (`offen`, dieser Absatz sagt nichts mehr). Für andere `offen`.
    @key 10008215/p255/abs10 -/
def behandlungsbeitragWienerLinien (z37WienerLinien2019 : Bool) (tag : Datum) : Wertung :=
  if z37WienerLinien2019 && t ⟨2020, 1, 1⟩ ≤ t tag && t tag ≤ t ⟨2024, 12, 31⟩ then nein else offen

theorem bkuvg_bedienstete_255 :
    kuendigungWegenReform255 true true = nein ∧ kuendigungWegenReform255 false true = offen ∧ kuendigungWegenReform255 true false = offen ∧
    behandlungsbeitragWienerLinien true ⟨2024, 12, 31⟩ = nein ∧ behandlungsbeitragWienerLinien true ⟨2025, 1, 1⟩ = offen ∧
    behandlungsbeitragWienerLinien true ⟨2019, 12, 31⟩ = offen ∧ behandlungsbeitragWienerLinien true ⟨2020, 1, 1⟩ = nein ∧
    behandlungsbeitragWienerLinien false ⟨2024, 1, 1⟩ = offen := by decide +kernel

/-! ## Zustimmungsrecht der Gewerkschaft vida und Amtsdauer (§§ 255 Abs 7, 292 Abs 4, 6) -/

/-- Die Angelegenheiten der §§ 255 Abs 7 und 292 Abs 6. -/
inductive Angelegenheit where
  /-- Gesamtverträge im Sinne des Sechsten Teils des ASVG. -/
  | gesamtvertrag
  /-- Satzung und Krankenordnung. -/
  | satzungKrankenordnung
  /-- Richtlinien des Unterstützungsfonds. -/
  | unterstuetzungsfonds
  /-- Eigene Einrichtungen und Beteiligungen der früheren Versicherungsanstalt für Eisenbahnen und Bergbau. -/
  | vaebEinrichtungen
  deriving DecidableEq, Repr

/-- §§ 255 Abs 7 (bis 31. Dezember 2024) und 292 Abs 6 (bis 31. Dezember 2029): Braucht der Beschluss die Zustimmung der von der Gewerkschaft vida entsandten stimmberechtigten Mitglieder? Bei den
    ersten drei Angelegenheiten nur, soweit Personen aus dem Kreis der ehemaligen Versicherten der Versicherungsanstalt für Eisenbahnen und Bergbau betroffen sind (`betrifftEhemaligeVaeb`). Nach
    2029 nicht mehr nach diesen Absätzen. Für Tage vor dem 1. Jänner 2020 und vom 1. Jänner bis 30. September 2025 sagt das Modell `offen` (Beginn des § 292 Abs 6 nicht bestimmt).
    @key 10008215/p255/abs7/satz1
    @key 10008215/p255/abs7/z1
    @key 10008215/p255/abs7/z2
    @key 10008215/p255/abs7/z3
    @key 10008215/p255/abs7/z4
    @key 10008215/p255/abs7/s1
    @key 10008215/p292/abs6/satz1
    @key 10008215/p292/abs6/z1
    @key 10008215/p292/abs6/z2
    @key 10008215/p292/abs6/z3
    @key 10008215/p292/abs6/z4
    @key 10008215/p292/abs6/s1 -/
def zustimmungVidaErforderlich (a : Angelegenheit) (betrifftEhemaligeVaeb : Bool) (tag : Datum) : Wertung :=
  if t tag < t ⟨2020, 1, 1⟩ then offen
  else if t ⟨2029, 12, 31⟩ < t tag then nein
  else if t ⟨2025, 1, 1⟩ ≤ t tag && t tag < t ⟨2025, 10, 1⟩ then offen
  else if a = .vaebEinrichtungen || betrifftEhemaligeVaeb then ja
  else nein

theorem bkuvg_zustimmung_vida :
    zustimmungVidaErforderlich .gesamtvertrag true ⟨2024, 12, 31⟩ = ja ∧ zustimmungVidaErforderlich .gesamtvertrag false ⟨2024, 12, 31⟩ = nein ∧
    zustimmungVidaErforderlich .vaebEinrichtungen false ⟨2027, 1, 1⟩ = ja ∧ zustimmungVidaErforderlich .satzungKrankenordnung true ⟨2025, 1, 1⟩ = offen ∧
    zustimmungVidaErforderlich .satzungKrankenordnung true ⟨2025, 9, 30⟩ = offen ∧ zustimmungVidaErforderlich .satzungKrankenordnung true ⟨2025, 10, 1⟩ = ja ∧
    zustimmungVidaErforderlich .unterstuetzungsfonds true ⟨2029, 12, 31⟩ = ja ∧ zustimmungVidaErforderlich .unterstuetzungsfonds true ⟨2030, 1, 1⟩ = nein ∧
    zustimmungVidaErforderlich .gesamtvertrag true ⟨2019, 12, 31⟩ = offen ∧ zustimmungVidaErforderlich .gesamtvertrag true ⟨2020, 1, 1⟩ = ja := by decide +kernel

/-- § 292 Abs 4: Läuft am Tag die verkürzte Amtsdauer (1. Oktober 2025 bis 31. Dezember 2029, abweichend von § 137)? Außerhalb sagt der Absatz nichts. Die Neuentsendung war bis zum Ablauf des
    30. September 2025 vorzunehmen.
    @key 10008215/p292/abs4/satz1
    @key 10008215/p292/abs4/satz2 -/
def amtsdauer2025Laeuft (tag : Datum) : Wertung := if t ⟨2025, 10, 1⟩ ≤ t tag && t tag ≤ t ⟨2029, 12, 31⟩ then ja else offen

theorem bkuvg_amtsdauer_2025 :
    amtsdauer2025Laeuft ⟨2025, 9, 30⟩ = offen ∧ amtsdauer2025Laeuft ⟨2025, 10, 1⟩ = ja ∧ amtsdauer2025Laeuft ⟨2029, 12, 31⟩ = ja ∧
    amtsdauer2025Laeuft ⟨2030, 1, 1⟩ = offen := by decide +kernel

/-! ## COVID-19: Kostenersatz durch den Bund (§§ 284 Abs 5, 292 Abs 7) -/

/-- §§ 284 Abs 5 und 292 Abs 7: Bis wann sind die Unterlagen für den Kostenersatz des Bundes bei sonstigem Anspruchsverlust vorzulegen? Aufwendungen 2020 bis 2022 bis 31. Dezember 2023, 2023 bis
    31. Dezember 2024, 2024 bis 31. Dezember 2025 (§ 284 Abs 5); nach § 263 für 2025 bis 31. Dezember 2026, für 2026 und 2027 bis 31. Oktober 2027. Sonst `none`.
    @key 10008215/p284/abs5/satz1
    @key 10008215/p292/abs7/satz1 -/
def vorlageFrist (aufwandsjahr : Nat) : Option Datum :=
  match aufwandsjahr with
  | 2020 | 2021 | 2022 => some ⟨2023, 12, 31⟩
  | 2023 => some ⟨2024, 12, 31⟩
  | 2024 => some ⟨2025, 12, 31⟩
  | 2025 => some ⟨2026, 12, 31⟩
  | 2026 | 2027 => some ⟨2027, 10, 31⟩
  | _ => none

/-- §§ 284 Abs 5 Satz 2, 292 Abs 7 Satz 2: Ist die Vorlage am Tag noch rechtzeitig? Der Bundesminister kann auf Antrag eine neue Frist setzen (`neueFrist`). Fällt das Ende auf einen freien Tag, ist der Tag
    danach bis zum nächsten Werktag `offen` (Verschiebung als Lesart). Ohne Frist (`none`) `offen`.
    @key 10008215/p284/abs5/satz2
    @key 10008215/p292/abs7/satz2 -/
def vorlageRechtzeitig (aufwandsjahr : Nat) (neueFrist : Option Datum) (tag : Datum) : Wertung :=
  match neueFrist.orElse (fun _ => vorlageFrist aufwandsjahr) with
  | some f => rechtzeitigMitOderOhneVerschiebung f tag
  | none => offen

theorem bkuvg_vorlage_kostenersatz :
    vorlageFrist 2022 = some ⟨2023, 12, 31⟩ ∧ vorlageFrist 2025 = some ⟨2026, 12, 31⟩ ∧ vorlageFrist 2019 = none ∧ vorlageFrist 2028 = none ∧
    vorlageRechtzeitig 2025 none ⟨2026, 12, 31⟩ = ja ∧ vorlageRechtzeitig 2025 none ⟨2027, 1, 1⟩ = nein ∧
    vorlageRechtzeitig 2026 none ⟨2027, 10, 31⟩ = ja ∧ vorlageRechtzeitig 2027 none ⟨2027, 11, 2⟩ = offen ∧
    vorlageRechtzeitig 2027 none ⟨2027, 11, 3⟩ = nein ∧ vorlageRechtzeitig 2025 (some ⟨2027, 3, 31⟩) ⟨2027, 3, 31⟩ = ja ∧
    vorlageRechtzeitig 2028 none ⟨2028, 1, 1⟩ = offen ∧
    vorlageFrist 2023 = some ⟨2024, 12, 31⟩ ∧ vorlageFrist 2024 = some ⟨2025, 12, 31⟩ ∧ vorlageRechtzeitig 2027 none ⟨2027, 11, 1⟩ = offen := by decide +kernel

/-! ## Impfung gegen SARS-CoV-2 (§ 263, bis 31. März 2027) -/

/-- §§ 263, 292 Abs 2: Gilt § 263 in der Fassung 2025 an diesem Tag? Vom 1. April 2025 bis 30. März 2027 ja. Für den 31. März 2027 `offen` („tritt mit 31. März 2027 außer Kraft“ lässt beide
    Lesarten; das RIS führt die Fassung bis 30. März). Danach nein. Vor dem 1. April 2025 galten andere Fassungen (`offen`).
    @key 10008215/p292/abs2 -/
def impfregelGilt (tag : Datum) : Wertung :=
  if t tag < t ⟨2025, 4, 1⟩ then offen
  else if t tag < t ⟨2027, 3, 31⟩ then ja
  else if t tag = t ⟨2027, 3, 31⟩ then offen
  else nein

/-- § 263 Abs 1: Wer darf auf Rechnung der Versicherungsanstalt impfen? -/
inductive Impfende where
  | arztNiedergelassen
  | gruppenpraxis
  | primaerversorgungseinheit
  | selbstaendigesAmbulatorium
  /-- Öffentliche Impfstelle eines Landes oder einer Gemeinde (Abs 3: nur Abs 2 gilt). -/
  | oeffentlicheImpfstelle
  | sonstige
  deriving DecidableEq, Repr

/-- § 263 Abs 1: Berechtigung, mit dem vom Bund gestellten und finanzierten Impfstoff auf Rechnung der Versicherungsanstalt zu impfen; für andere Stellen, anderen Impfstoff und andere Tage sagt er nichts (`offen`).
    @key 10008215/p263/abs1 -/
def impfBerechtigt263 (wer : Impfende) (bundesImpfstoff : Bool) (tag : Datum) : Wertung :=
  if impfregelGilt tag = ja && bundesImpfstoff && (wer == .arztNiedergelassen || wer == .gruppenpraxis || wer == .primaerversorgungseinheit || wer == .selbstaendigesAmbulatorium) then ja else offen

/-- § 263 Abs 2 und 3: Honorar der Versicherungsanstalt je Impfung samt Aufklärung und Dokumentation (Cent; der Bund ersetzt es aus COVID-19-Mitteln): 15 Euro für die in Abs 1 genannten und für
    öffentliche Impfstellen (Abs 3). Nur für Impfungen mit dem vom Bund gestellten Impfstoff (Abs 1; für die Impfstellen des Abs 3 als Lesart). Sonst, außerhalb der Geltung oder für andere Stellen `none`.
    @key 10008215/p263/abs2/satz1
    @key 10008215/p263/abs2/satz3
    @key 10008215/p263/abs3 -/
def impfHonorar263 (wer : Impfende) (bundesImpfstoff : Bool) (tag : Datum) : Option Nat :=
  if impfregelGilt tag = ja && bundesImpfstoff && wer != .sonstige then some 1500 else none

/-- § 263 Abs 2 Satz 2: Zuzahlung der Patienten zulässig? Für die erfassten Impfungen nein, sonst sagt der Satz nichts.
    @key 10008215/p263/abs2/satz2 -/
def zuzahlungZulaessig263 (wer : Impfende) (bundesImpfstoff : Bool) (tag : Datum) : Wertung :=
  if impfregelGilt tag = ja && bundesImpfstoff && wer != .sonstige then nein else offen

theorem bkuvg_impfung_263 :
    impfregelGilt ⟨2025, 3, 31⟩ = offen ∧ impfregelGilt ⟨2025, 4, 1⟩ = ja ∧ impfregelGilt ⟨2027, 3, 30⟩ = ja ∧ impfregelGilt ⟨2027, 3, 31⟩ = offen ∧
    impfregelGilt ⟨2027, 4, 1⟩ = nein ∧ impfBerechtigt263 .gruppenpraxis true ⟨2027, 1, 5⟩ = ja ∧ impfBerechtigt263 .arztNiedergelassen true ⟨2027, 1, 5⟩ = ja ∧
    impfBerechtigt263 .primaerversorgungseinheit true ⟨2027, 1, 5⟩ = ja ∧ impfBerechtigt263 .selbstaendigesAmbulatorium true ⟨2027, 1, 5⟩ = ja ∧
    impfBerechtigt263 .gruppenpraxis false ⟨2027, 1, 5⟩ = offen ∧ impfBerechtigt263 .sonstige true ⟨2027, 1, 5⟩ = offen ∧
    impfBerechtigt263 .oeffentlicheImpfstelle true ⟨2027, 1, 5⟩ = offen ∧
    impfBerechtigt263 .gruppenpraxis true ⟨2027, 4, 1⟩ = offen ∧ impfHonorar263 .oeffentlicheImpfstelle true ⟨2027, 1, 5⟩ = some 1500 ∧
    impfHonorar263 .sonstige true ⟨2027, 1, 5⟩ = none ∧ impfHonorar263 .arztNiedergelassen true ⟨2027, 3, 31⟩ = none ∧
    impfHonorar263 .arztNiedergelassen false ⟨2027, 1, 5⟩ = none ∧ zuzahlungZulaessig263 .gruppenpraxis false ⟨2027, 1, 5⟩ = offen ∧
    zuzahlungZulaessig263 .gruppenpraxis true ⟨2027, 1, 5⟩ = nein ∧ zuzahlungZulaessig263 .sonstige true ⟨2027, 1, 5⟩ = offen := by decide +kernel

/-! ## Sonderwochengeld, rückwirkend (§ 288) -/

/-- § 288 Abs 1: Sind die §§ 1 Abs 1 Z 39 und 40, 3 Z 1, 5 Abs 1 Z 9 und 10, 6 Abs 1 Z 8 und 9 sowie 84 Abs 1, 4 und 5 in der Fassung 2024 (rückwirkend ab 1. September 2022) anzuwenden? Nur, wenn der
    Zeitpunkt nach § 120 Z 3 ASVG (Eintritt des Versicherungsfalls der Mutterschaft) nach dem 31. August 2022 eintrat; sonst nicht nach diesem Absatz.
    @key 10008215/p288/abs1 -/
def mutterschaftsfassung2024 (versicherungsfall120 : Datum) : Bool := decide (t ⟨2022, 8, 31⟩ < t versicherungsfall120)

/-- § 288 Abs 2 Satz 1: Konnte bis zum Tag `antrag` noch ein Antrag auf Sonderwochengeld (§ 163 ASVG) oder Nachbemessung des Wochengelds (§ 162 Abs 3a) gestellt werden? Nur für einen Zeitpunkt vor dem Tag
    der Kundmachung des BGBl. I Nr. 64/2024 (`kundmachung`) gilt die Frist 30. Juni 2025; sonst sagt der Satz nichts (`offen`).
    @key 10008215/p288/abs2/satz1 -/
def nachholAntrag288 (versicherungsfall120 kundmachung antrag : Datum) : Wertung :=
  if mutterschaftsfassung2024 versicherungsfall120 && t versicherungsfall120 < t kundmachung then ofBool (decide (t antrag ≤ t ⟨2025, 6, 30⟩))
  else offen

/-- § 288 Abs 2 Satz 2: Ruht ein rückwirkendes Sonderwochengeld? Ja, für Zeiträume, in denen das Entgelt nach § 14 Abs 2 MSchG oder vergleichbaren österreichischen Vorschriften fortgezahlt wurde.
    Sonst regelt der Satz nichts (`offen`).
    @key 10008215/p288/abs2/satz2 -/
def sonderwochengeldRuht288 (rueckwirkend entgeltFortgezahlt : Bool) : Wertung := if rueckwirkend && entgeltFortgezahlt then ja else offen

theorem bkuvg_sonderwochengeld_288 :
    mutterschaftsfassung2024 ⟨2022, 9, 1⟩ = true ∧ mutterschaftsfassung2024 ⟨2022, 8, 31⟩ = false ∧
    nachholAntrag288 ⟨2023, 1, 1⟩ ⟨2024, 7, 4⟩ ⟨2025, 6, 30⟩ = ja ∧ nachholAntrag288 ⟨2023, 1, 1⟩ ⟨2024, 7, 4⟩ ⟨2025, 7, 1⟩ = nein ∧
    nachholAntrag288 ⟨2024, 7, 4⟩ ⟨2024, 7, 4⟩ ⟨2025, 1, 1⟩ = offen ∧ nachholAntrag288 ⟨2022, 8, 31⟩ ⟨2024, 7, 4⟩ ⟨2025, 1, 1⟩ = offen ∧
    sonderwochengeldRuht288 true true = ja ∧ sonderwochengeldRuht288 true false = offen ∧ sonderwochengeldRuht288 false true = offen := by decide +kernel

/-! ## Überweisungen an den Gesundheitsreformfonds (§ 295) -/

/-- § 295: Die BVAEB als Pensionsversicherungsträger überweist bis 28. Februar des Jahres (Cent). Ergebnis: Betrag und rechnerischer letzter Tag; außerhalb 2026 bis 2030 `none`. Fällt der 28. Februar
    auf einen freien Tag (2027: Sonntag), verschiebt das Modell nicht.
    @key 10008215/p295/t1 -/
def reformfondsUeberweisung (jahr : Nat) : Option (Nat × Datum) :=
  (match jahr with
    | 2026 => some 1920000000 | 2027 => some 1960000000 | 2028 => some 2010000000 | 2029 => some 2070000000 | 2030 => some 2170000000
    | _ => none).map fun b => (b, ⟨jahr, 2, 28⟩)

theorem bkuvg_reformfonds_295 :
    reformfondsUeberweisung 2026 = some (1920000000, ⟨2026, 2, 28⟩) ∧ reformfondsUeberweisung 2027 = some (1960000000, ⟨2027, 2, 28⟩) ∧
    reformfondsUeberweisung 2028 = some (2010000000, ⟨2028, 2, 28⟩) ∧ reformfondsUeberweisung 2029 = some (2070000000, ⟨2029, 2, 28⟩) ∧
    reformfondsUeberweisung 2030 = some (2170000000, ⟨2030, 2, 28⟩) ∧ reformfondsUeberweisung 2025 = none ∧ reformfondsUeberweisung 2031 = none := by decide

/-! ## Geldstrafen, Immobilienfonds, Telearbeit (§§ 245 Abs 2, 297 Abs 3, 257, 266, 291) -/

/-- § 297 Abs 3: Ist § 136 Abs 2 in der Fassung 2026 (der Versicherungsträger trägt Verwaltungsgeldstrafen der Mitglieder der Verwaltungskörper) auf die Strafe anzuwenden? Nur auf Geldstrafen, die nach
    dem 1. Jänner 2026 mit rechtskräftiger Entscheidung verhängt wurden; sonst sagt der Absatz nichts.
    @key 10008215/p297/abs3 -/
def strafuebernahmeAnwendbar297 (rechtskraeftigVerhaengt : Datum) : Wertung := if t ⟨2026, 1, 1⟩ < t rechtskraeftigVerhaengt then ja else offen

/-- § 245 Abs 2: Gilt § 152 in der Fassung vom 31. Dezember 2015 weiter? Auf Immobilienfonds, in die vor dem 1. Jänner 2016 veranlagt wurde, ja; sonst sagt der Absatz nichts.
    @key 10008215/p245/abs2 -/
def alteVeranlagungsregel245 (veranlagtAm : Datum) : Wertung := if t veranlagtAm < t ⟨2016, 1, 1⟩ then ja else offen

/-- Welche Fassung des § 90 Abs 1a und 1b (Dienstunfall bei Arbeit zu Hause) gilt für den Versicherungsfall? -/
inductive HeimarbeitFassung where
  /-- COVID-19-Regelung (rückwirkend ab 11. März 2020). -/
  | covid2020
  /-- Homeoffice-Regelung ab 1. April 2021. -/
  | homeoffice2021
  /-- Telearbeitsregelung ab 1. Jänner 2025 (geltende Fassung, siehe `BKUVG.Dienstunfall`). -/
  | telearbeit2025
  deriving DecidableEq, Repr

/-- §§ 257, 266 Abs 1 bis 3, 291: Die Fassung nach dem Tag des Versicherungsfalls; vor dem 11. März 2020 regeln diese Absätze nichts (`none`). Die Texte der alten Fassungen rechnet das Modell nicht.
    @key 10008215/p266/abs1/z1
    @key 10008215/p266/abs1/z2
    @key 10008215/p266/abs3
    @key 10008215/p291/t1 -/
def heimarbeitFassung (versicherungsfall : Datum) : Option HeimarbeitFassung :=
  if t versicherungsfall < t ⟨2020, 3, 11⟩ then none
  else if t versicherungsfall < t ⟨2021, 4, 1⟩ then some .covid2020
  else if t versicherungsfall < t ⟨2025, 1, 1⟩ then some .homeoffice2021
  else some .telearbeit2025

theorem bkuvg_uebergang_2026 :
    strafuebernahmeAnwendbar297 ⟨2026, 1, 2⟩ = ja ∧ strafuebernahmeAnwendbar297 ⟨2026, 1, 1⟩ = offen ∧
    alteVeranlagungsregel245 ⟨2015, 12, 31⟩ = ja ∧ alteVeranlagungsregel245 ⟨2016, 1, 1⟩ = offen ∧
    heimarbeitFassung ⟨2020, 3, 10⟩ = none ∧ heimarbeitFassung ⟨2020, 3, 11⟩ = some .covid2020 ∧ heimarbeitFassung ⟨2021, 3, 31⟩ = some .covid2020 ∧
    heimarbeitFassung ⟨2021, 4, 1⟩ = some .homeoffice2021 ∧ heimarbeitFassung ⟨2024, 12, 31⟩ = some .homeoffice2021 ∧
    heimarbeitFassung ⟨2025, 1, 1⟩ = some .telearbeit2025 := by decide +kernel

end AustrianLawLean.BKUVG.Schlussbestimmungen
