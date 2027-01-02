import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# Tiroler Fördertransparenzgesetz (Tir FTG): Veröffentlichung, Zusammenrechnung, Leistungsmitteilung und Löschung

Fassung: Gesetzesnummer 20000530, RIS, geltende Fassung am 1. Jänner 2027; § 1 (`LTI40052611`), § 3 (`LTI40047720`), § 5 (`LTI40053004`), § 11 (`LTI40053010`), § 12 (`LTI40053011`), § 13 (`LTI40053012`), § 15 (`LTI40053014`), § 18 (`LTI40053002`). Der Text wurde am 1. Januar 2027 vollständig gelesen; die Vorfassungen (§ 3 von 2013, 2019 und 2022) nicht. Das Modell gilt deshalb nur für die heute geltende Fassung. Die Fristenbausteine (Ende, Jahrestag, Verschiebung nach § 33 Abs 2 AVG, Vollständigkeit am 1. März) stehen im gemeinsamen Modul `Foerdertransparenz.Fristen`. § 3 gilt seit 1. Juli 2022.

Wortlaut, auf den sich die Sätze stützen:
* § 3 Abs 1 lit c: „gleichartige Förderungen, die einer natürlichen oder juristischen Person oder einer Personengemeinschaft mit dem gleichen
  Förderungsgegenstand innerhalb von zwei Jahren ausbezahlt wurden, zusammenzuzählen sind“.
* § 3 Abs 1 Satz 2: „spätestens bis zum Ende des Folgemonats der Auszahlung zu aktualisieren“ (nur, „soweit sich diese beziffern lassen“).
* § 3 Abs 3: „Nicht zu veröffentlichen sind:“ (lit a bis c: besondere Kategorien, berufliches Fortkommen, geringes Einkommen).
* § 3 Abs 4: „Die Informationen müssen vom Zeitpunkt ihrer Veröffentlichung an zwei Jahre lang maschinenlesbar öffentlich zugänglich und
  abrufbar sein und sind nach dem Ablauf von weiteren fünf Jahren zu löschen.“
* § 12 Abs 3: „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“.
* § 13 Abs 1: „unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen ab der Gewährung bzw. ab Aus- oder
  Rückzahlung der Förderung“.
* § 15 Abs 2: „zehn Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen“.
* § 18 Abs 5: „ab dem 28. Februar 2026“ (lit a und b von § 5 Abs 5) und „ab dem 28. August 2026“ (lit c).

## Geltungsbeginn

Dieses Modul hat keinen eigenen Geltungsbeginn; die Pflicht zur Leistungsmitteilung beginnt nach § 18 Abs 5 am 28. Februar 2026 bzw.
28. August 2026 (`pflichtStichtag`). Die Fassung LGBl. Nr. 61/2025, auf die § 18 Abs 5 verweist, und ihr Inkrafttreten stehen im gelesenen
Text nicht; das Modell nimmt an, dass sie am 1. Jänner 2027 gilt (RIS). Die Geltung der Pflicht vor dem Beginn ist nicht geregelt; das Modell antwortet dort `offen`.

## Annahmen

* **Ereignistag nicht mitgezählt** (wie im gemeinsamen Modul): „ab der Gewährung“ endet die 14-Tage-Frist am Tag `ereignis + 14`.
* **Verschiebung offen** (gemeinsames Modul, `endeMitVerschiebung`): Das Gesetz sagt nicht, ob ein Fristende auf einen Samstag, Sonntag oder
  Feiertag auf den nächsten Werktag rückt. Fällt das Ende auf einen freien Tag, ist es zwischen beiden Tagen `offen`.
* **Pflicht nach dem Tag der Gewährung (Lesart).** § 18 Abs 5 nennt den Beginn der Pflicht, aber nicht, ob eine Förderung, die vor diesem Tag
  gewährt wurde, später zu melden ist. Das Modell stellt auf den Tag des Ereignisses ab (`zeitlichePflicht`); eine andere Lesart
  ändert das Ergebnis nur für Förderungen, die vor dem Beginn gewährt wurden.
* **Zusammenrechnung: Zweijahreszeitraum (Lesart).** „innerhalb von zwei Jahren“ nennt keinen Anknüpfungspunkt. Das Modell fragt, ob beide
  Auszahlungen in einem Zeitraum von zwei Jahren ab der früheren liegen. Der Jahrestag selbst ist nicht geregelt und bleibt `offen`.
* **Löschung nach Jahren:** Der Jahrestag steht als Beginn des Zeitraums, wie im gemeinsamen Modul. Am Jahrestag selbst ist die Pflicht `offen`, an freien Tagen bis zum nächsten Werktag.
* **Gewährung oder Auszahlung (Lesart).** Der Text knüpft die Meldung an die Gewährung „bzw. ab Aus- oder Rückzahlung“. Das Modell rechnet mit
  einem Ereignistag; fallen Gewährung und Auszahlung auseinander, ist das Ergebnis nur gesichert, wenn beide Tage dasselbe Ergebnis geben.
* **Unverzüglichkeit.** `unverzueglich = nein` (zumutbar, aber nicht erfolgt) ist nicht darstellbar: das gemeinsame Modul gibt dann `offen`.
  Die Unzumutbarkeit ist eine eigene Eingabe, die der Aufrufer setzt.
* **Vorbehalt der Aktualisierung:** „soweit sich diese beziffern lassen“ ist eine Eingabe (`beziffert`), keine Zahl.

## Rechtsprechung

Suche im RIS nach ‚Tiroler Fördertransparenzgesetz‘ (Vwgh, Lvwg, Vfgh) ohne Treffer; bei Stand 1. Januar 2027 gibt es keine Entscheidung
zu diesem Gesetz im Modell. Die Suche nach den Bestimmungen selbst ist nicht abgeschlossen.

## Befunde

* Die Zusammenrechnung nach § 3 Abs 1 lit c verlangt gleichartige Förderungen mit gleichem Gegenstand; ohne diese Eingabe ergibt sie kein `ja`.
* Eine Veröffentlichung endet für das Land nicht mit dem Ende der Zugänglichkeit: zwei Jahre ist die Pflicht zur Zugänglichkeit, erst
  sieben Jahre nach der Veröffentlichung die Pflicht zur Löschung (§ 3 Abs 4). Nach zwei Jahren steht also noch nicht fest, dass gelöscht ist.

## Spannungen

Keine belegten Spannungen.

## Nicht modelliert

* § 3 Abs 1 Satz 1 (Bereitstellung der Anwendung) und die Angaben der Abfrage in § 3 Abs 1 lit a, b, d: Inhalt der Anwendung, nicht
  rechnerisch.
* § 3 Abs 2 (Veröffentlichung auf der Website): nur ob zu veröffentlichen ist (`veroeffentlichungPflicht`), nicht Form und Verfahren.
* § 3 Abs 5 (Kredite): Die ausbezahlte Kreditsumme wird veröffentlicht; gleiche Fristen, Rechenregel nicht ausgeführt.
* § 3a (nicht in Kraft).
* § 4 bis § 11 (Begriffe, Leistungsempfänger, Leistungsverpflichtete, leistende und abfrageberechtigte Stellen, vom Land verschiedene
  Rechtsträger): Begriffe und Zuständigkeit, nur als Eingaben (`ausgenommen`, `ohneKontrolle`).
* § 13 Abs 2 (Jahresbetrag einer Leistung über ein Kalenderjahr, Mitteilung bis einen Monat nach dem Jahr): Wahlrecht mit eigener Monatsfrist;
  die Zählweise der Monatsfrist ist im Gesetz nicht geregelt.
* § 14 (Transparenzportalabfrage vor der Gewährung): Pflicht ohne Frist außer „spätestens vor Gewährung“.
* § 15 Abs 1, 3 bis 5 (Datenkategorien, Datensicherheit, Ergänzungsregister): keine Frist.
* § 16 (Registerabfrage), § 17 (Verweisungen auf die Bundesgesetze in der genannten Fassung). § 18 Abs 4 steht in
  `paragraf3Anwendbar`; die Ausnahme nach Satz 2 ist eine eigene Eingabe. Für Auszahlungen nach dem 1. Jänner 2022 rechnet das Modell mit der heutigen Fassung; die Fassungen
  dazwischen sind nicht gelesen.
* § 18 Abs 2 und 3 (frühere Übergangsbestimmungen für 2013 und 2021): keine offene Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 12, 13, 15, 18 TirFTG | `zeitlichePflicht`, `folgemonatEnde`, `zusammenzaehlen`, `vollstaendigkeitTirol`


namespace AustrianLawLean.TirFTG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Die Kategorien des § 5 Abs 5 (Geltungsbereich der Leistungsmitteilung nach § 13 Abs 1). -/
inductive Kategorie where
  /-- § 5 Abs 5 lit a: Förderungen im Bereich der Privatwirtschaftsverwaltung des Landes. -/
  | privatwirtschaft
  /-- § 5 Abs 5 lit b: Förderungen im Bereich der landesgesetzlich bestimmten Hoheitsverwaltung. -/
  | hoheitlich
  /-- § 5 Abs 5 lit c: Förderungen mit Mitteln des Landes, abgewickelt von Rechtsträgern unter der Kontrolle des Rechnungshofes. -/
  | rechnungshofRechtstraeger
  deriving DecidableEq, Repr

/-- Beginn der Pflicht nach § 18 Abs 5: lit a und b ab 28. Februar 2026, lit c ab 28. August 2026. -/
def pflichtStichtag : Kategorie → Datum
  | .privatwirtschaft => ⟨2026, 2, 28⟩
  | .hoheitlich => ⟨2026, 2, 28⟩
  | .rechnungshofRechtstraeger => ⟨2026, 8, 28⟩

/-- Zeitlicher Teil der Pflicht: `offen` für Ereignisse vor dem Stichtag (die Fassungen davor sind nicht gelesen, siehe Kopf), sonst `ja`.
    Tage vor 2000 ergeben `offen`, weil die Tagzählung des Datum-Moduls 2000 beginnt.

@key 20000530/p18@LTI40053002/abs5 -/
def zeitlichePflicht (g : Kategorie) (ereignis : Datum) : Wertung :=
  if ereignis.jahr < 2000 then .offen
  else if ereignis.toTag < (pflichtStichtag g).toTag then .offen
  else .ja

/-- Besteht die Pflicht zur Leistungsmitteilung nach § 13 Abs 1? `ausgenommen` ist eine Entschädigung (§ 5 Abs 1 lit f), eine Übermittlung
    nach § 23 Abs 1 Z 3 TDBG 2012 oder eine Nicht-Förderung nach § 5 Abs 6 (etwa eine Sachleistung), vom Aufrufer zusammengefasst;
    `ohneKontrolle` ein vom Land verschiedener Rechtsträger ohne Kontrolle durch den Rechnungshof (§ 11). Jedes `ja` dieser beiden schließt
    die Pflicht aus.

    `nurWeitergabe`: Der Empfänger muss die Mittel ohne Gegenleistung zum eigenen Nutzen weitergeben (§ 6 Abs 2, er gilt dann nicht als
    Leistungsempfänger) und ist nicht zu ihrer Verwendung nach § 7 Abs 1 verpflichtet. Zahlungen an Leistungsverpflichtete sind nach § 7
    Abs 2 insoweit wie Förderungen zu behandeln; wer nach § 7 Abs 1 verpflichtet ist, ist hier also `nein`. Ob eine Zahlung an einen bloß
    Weitergebenden außerhalb des § 7 zu melden ist, sagt § 13 Abs 1 nicht: das Ergebnis ist höchstens `offen`.

@key 20000530/p13@LTI40053012/abs1/satz1
@key 20000530/p11@LTI40053010/t1 -/
def leistungsmitteilungPflicht (g : Kategorie) (ereignis : Datum) (ausgenommen ohneKontrolle nurWeitergabe : Wertung) : Wertung :=
  Wertung.und (Wertung.und (zeitlichePflicht g ereignis) (Wertung.nicht (Wertung.oder ausgenommen ohneKontrolle)))
    (match nurWeitergabe with
     | .nein => .ja
     | _ => .offen)

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 13 Abs 1: `none`, wenn keine Pflicht besteht; sonst die Rechtzeitigkeit des gemeinsamen Moduls
    (`mitteilungRechtzeitig`: 14 Tage ab dem Ereignis, Verschiebung offen). Bei einer Leistung für länger als ein Kalenderjahr (`mehrjaehrig`,
    § 13 Abs 2: der Jahresbetrag „kann“ binnen eines Monats nach dem Kalenderjahr mitgeteilt werden) ist die Rechtzeitigkeit `offen`, weil
    diese Fristen je Jahr nicht gerechnet sind.

@key 20000530/p13@LTI40053012/abs1/satz2 -/
def mitteilungRechtzeitigTirol (g : Kategorie) (ereignis meldung : Datum) (ausgenommen ohneKontrolle nurWeitergabe unverzueglich mehrjaehrig : Wertung) :
    Option Wertung :=
  match leistungsmitteilungPflicht g ereignis ausgenommen ohneKontrolle nurWeitergabe with
  | .nein => none
  | .offen => some .offen
  | .ja =>
    match mehrjaehrig with
    | .nein => some (mitteilungRechtzeitig ereignis meldung unverzueglich)
    | .ja | .offen => some .offen

/-- § 18 Abs 4: § 3 in der Fassung LGBl. Nr. 63/2022 gilt für Förderungen, „die nach dem 1. Jänner 2022 ausbezahlt werden“; davon
    ausgenommen sind Förderungen nach § 3 Abs 2 lit a der Fassung LGBl. Nr. 144/2018, die vor dem Inkrafttreten von LGBl. Nr. 63/2022
    zugesichert wurden (Eingabe altzusage). Für frühere Auszahlungen und für die Ausnahme ist die ältere Fassung nicht gelesen: `offen`.

@key 20000530/p18@LTI40053002/abs4/satz1
@key 20000530/p18@LTI40053002/abs4/satz2 -/
def paragraf3Anwendbar (auszahlung : Datum) (altzusage : Wertung) : Wertung :=
  if Datum.lt ⟨2022, 1, 1⟩ auszahlung then (match altzusage with | .nein => .ja | _ => .offen) else .offen

/-- Das Ende der Aktualisierung „spätestens bis zum Ende des Folgemonats der Auszahlung“ (§ 3 Abs 1 Satz 2): der letzte Tag des Monats nach dem
    Monat der Auszahlung. Fällt er auf einen freien Tag, ist das Ende `offen` (gemeinsames Modul).

@key 20000530/p3@LTI40047720/abs1/satz2 -/
def folgemonatEnde (auszahlung : Datum) : Ende :=
  let j := if auszahlung.monat = 12 then auszahlung.jahr + 1 else auszahlung.jahr
  let m := if auszahlung.monat = 12 then 1 else auszahlung.monat + 1
  endeMitVerschiebung (AVG.Fristen.tagNr j m (Datum.tageImMonat j m))

/-- Aktualisierungspflicht und Frist, wenn sich die Zahlung beziffern lässt (Eingabe `beziffert`): `none`, wenn nicht; sonst die Pflicht
    (`offen` bleibt `offen`) und das Ende des Folgemonats.

@key 20000530/p3@LTI40047720/abs1/satz2 -/
def aktualisierungFrist (auszahlung : Datum) (altzusage beziffert : Wertung) : Option (Wertung × Ende) :=
  match beziffert with
  | .nein => none
  | w => some (Wertung.und w (paragraf3Anwendbar auszahlung altzusage), folgemonatEnde auszahlung)

/-- Zweijahreszeitraum für die Zusammenrechnung (Lesart, siehe Annahmen): `ja`, wenn die spätere Auszahlung vor dem Jahrestag der früheren liegt;
    `offen` am Jahrestag; sonst `nein`. `frueh` ist der frühere Tag. -/
def imZweijahreszeitraum (frueh spaet : Datum) : Wertung :=
  if frueh.jahr < 2000 then .offen
  else if spaet.toTag < (Datum.plusJahre frueh 2).toTag then .ja
  else if spaet.toTag = (Datum.plusJahre frueh 2).toTag then .offen
  else .nein

/-- Werden zwei Auszahlungen zusammengerechnet (§ 3 Abs 1 lit c)? `gleichartig` ist die Eingabe „gleichartige Förderungen … mit dem gleichen
    Förderungsgegenstand“ an dieselbe Person (Empfänger, Personengemeinschaft); ohne sie nein. Die Zählung ab der früheren Zahlung ist eine Lesart. Die Reihenfolge der beiden Tage spielt keine Rolle.
    `offen`, wenn § 3 auf eine der beiden Auszahlungen nicht sicher anzuwenden ist (§ 18 Abs 4).

@key 20000530/p3@LTI40047720/abs1/satz3 -/
def zusammenzaehlen (gleichartig altzusage : Wertung) (a b : Datum) : Wertung :=
  if paragraf3Anwendbar a altzusage ≠ .ja ∨ paragraf3Anwendbar b altzusage ≠ .ja then .offen
  else Wertung.und gleichartig (if a.toTag ≤ b.toTag then imZweijahreszeitraum a b else imZweijahreszeitraum b a)

/-- Nicht zu veröffentlichen (§ 3 Abs 3 lit a bis c): ein Ausschluss, wenn einer der drei Gründe vorliegt.

@key 20000530/p3@LTI40047720/abs3 -/
def veroeffentlichungAusgeschlossen (besondereDaten beruflichesFortkommen geringesEinkommen integritaet : Wertung) : Wertung :=
  Wertung.oder besondereDaten (Wertung.oder beruflichesFortkommen (Wertung.oder geringesEinkommen integritaet))

/-- Die Veröffentlichung nach § 3 Abs 2: nur, wenn kein Ausschluss nach § 3 Abs 3 vorliegt und kein Hinderungsgrund nach § 1 Abs 2 (Datenschutz,
    Geheimhaltung; Eingabe `hinderungsgrund`). `offen`, wenn § 3 nicht sicher anzuwenden ist (§ 18 Abs 4).

@key 20000530/p3@LTI40047720/abs2
@key 20000530/p1@LTI40052611/abs2 -/
def veroeffentlichungPflicht (auszahlung : Datum) (altzusage ausgeschlossen hinderungsgrund : Wertung) : Wertung :=
  if paragraf3Anwendbar auszahlung altzusage ≠ .ja then .offen
  else Wertung.und (Wertung.nicht ausgeschlossen) (Wertung.nicht hinderungsgrund)

/-- Zugänglichkeit: zwei Jahre ab der Veröffentlichung (§ 3 Abs 4 Satz 1). `ja` vor dem Jahrestag, `offen` am Jahrestag (bzw. im Bereich des
    verschobenen Endes), `nein` nach dem spätesten Ende und vor der Veröffentlichung; `offen`, wenn § 3 nach § 18 Abs 4 nicht
    sicher anzuwenden ist oder die Veröffentlichung vor der Auszahlung läge (unmöglich).

@key 20000530/p3@LTI40047720/abs4/satz1 -/
def zugaenglichPflicht (auszahlung : Datum) (altzusage : Wertung) (veroeffentlicht heute : Datum) : Wertung :=
  if paragraf3Anwendbar auszahlung altzusage ≠ .ja ∨ veroeffentlicht.lt auszahlung then .offen
  else if heute.lt veroeffentlicht then .nein
  else aufbewahrungPflicht veroeffentlicht heute 2 .nein

/-- Löschung der Informationen nach § 3 Abs 4 Satz 2: „nach dem Ablauf von weiteren fünf Jahren“, also sieben Jahre ab der Veröffentlichung.

@key 20000530/p3@LTI40047720/abs4 -/
def loeschungVeroeffentlichung (auszahlung : Datum) (altzusage : Wertung) (veroeffentlicht heute : Datum) : Wertung :=
  if paragraf3Anwendbar auszahlung altzusage ≠ .ja ∨ veroeffentlicht.lt auszahlung then .offen
  else loeschpflichtFaellig veroeffentlicht heute 7 .nein

/-- Vollständigkeitserklärung über die Leistungsangebote für das Kalenderjahr `jahr` (§ 12 Abs 3): bis spätestens 1. März des Folgejahres.
    Der Text nennt kein erstes Jahr; das Modell rechnet jedes Jahr und sagt damit nichts über frühere Fassungen. (Die Mitteilungen
    selbst sind nicht Gegenstand dieser Erklärung.) Das Ergebnis gilt nur für Jahre unter der heutigen Fassung.

@key 20000530/p12@LTI40053011/abs3 -/
def vollstaendigkeitTirol (jahr : Nat) : Ende :=
  vollstaendigkeitEnde jahr

/-- Löschung personenbezogener Daten nach § 15 Abs 2: zehn Jahre nach der Beendigung der vollständigen Abwicklung. `ausnahme` ist eine
    rechtliche Verpflichtung, die dem entgegensteht, oder ein anhängiges Verfahren (Eingabe).

@key 20000530/p15@LTI40053014/abs2 -/
def loeschungNachAbwicklung (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  loeschpflichtFaellig beendet heute 10 ausnahme

/-! ## Beispiele und Gegenbeispiele -/

/-- Eine Förderung vor dem 28. Februar 2026 ist nach dem Text nicht geregelt (`offen`); am 28. Februar 2026 ist sie meldepflichtig, für
    Hoheitsverwaltung wie Privatwirtschaft. Eine Zahlung an einen bloß Weitergebenden ohne Verwendungspflicht ist `offen`. -/
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 2, 27⟩ .nein .nein .nein = .offen := by decide +kernel
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 2, 28⟩ .nein .nein .nein = .ja := by decide +kernel
example : leistungsmitteilungPflicht .hoheitlich ⟨2026, 2, 28⟩ .nein .nein .nein = .ja := by decide +kernel
example : leistungsmitteilungPflicht .hoheitlich ⟨2026, 2, 28⟩ .ja .nein .nein = .nein := by decide +kernel
example : leistungsmitteilungPflicht .hoheitlich ⟨2026, 2, 28⟩ .nein .nein .ja = .offen := by decide +kernel
example : leistungsmitteilungPflicht .hoheitlich ⟨2026, 2, 28⟩ .ja .nein .ja = .nein := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 27⟩ .nein .nein .nein = .offen := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ .nein .ja .nein = .nein := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ .nein .offen .nein = .offen := by decide +kernel
example : zeitlichePflicht .privatwirtschaft ⟨1999, 12, 31⟩ = .offen := by decide +kernel

/-- Eine Auszahlung am 2. März 2026 ist bis 16. März 2026 gemeldet (Montag), die Meldung am 17. März ist verspätet. Ohne Pflicht gibt es
    keine Aussage über die Rechtzeitigkeit, auch nicht bei einer mehrjährigen Leistung. -/
example : mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .nein .nein .ja .nein = some .ja := by decide +kernel
example : mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .nein .nein .nein .ja .nein = some .nein := by decide +kernel
example : mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja .nein .nein .ja .nein = none := by decide +kernel
example : mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .ja .nein .nein .ja .ja = none := by decide +kernel
example : mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .nein .nein .ja .offen = some .offen := by
  decide +kernel

/-- Die Aktualisierung einer März-Auszahlung endet am 30. April 2026 (Donnerstag); eine Dezember-Auszahlung endet am 31. Januar 2027, einem Sonntag:
    das Ende liegt zwischen diesem Tag und dem Montag 1. Februar 2027. -/
example : folgemonatEnde ⟨2026, 3, 10⟩ = Ende.am (AVG.Fristen.tagNr 2026 4 30) := by decide +kernel
example : folgemonatEnde ⟨2026, 12, 5⟩ = Ende.offen (AVG.Fristen.tagNr 2027 1 31) (AVG.Fristen.tagNr 2027 2 1) := by decide +kernel
example : aktualisierungFrist ⟨2026, 3, 10⟩ .nein .nein = none := by decide +kernel
example : aktualisierungFrist ⟨2026, 3, 10⟩ .nein .offen = some (.offen, folgemonatEnde ⟨2026, 3, 10⟩) := by decide +kernel
example : mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .nein .nein .ja .ja = some .offen := by decide +kernel

/-- Zwei Auszahlungen an dieselbe Person mit gleichem Gegenstand, 31. Mai 2028 und 1. Juni 2026: innerhalb von zwei Jahren, also zusammenzurechnen;
    am zweiten Jahrestag ist es offen, danach nicht mehr. -/
example : zusammenzaehlen .ja .nein ⟨2026, 6, 1⟩ ⟨2028, 5, 31⟩ = .ja := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2028, 5, 31⟩ ⟨2026, 6, 1⟩ = .ja := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2028, 6, 2⟩ ⟨2026, 6, 1⟩ = .nein := by decide +kernel
example : zusammenzaehlen .ja .ja ⟨2028, 5, 31⟩ ⟨2026, 6, 1⟩ = .offen := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2026, 6, 1⟩ ⟨2028, 6, 1⟩ = .offen := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2026, 6, 1⟩ ⟨2028, 6, 2⟩ = .nein := by decide +kernel
example : zusammenzaehlen .nein .nein ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = .nein := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2022, 1, 1⟩ ⟨2022, 6, 1⟩ = .offen := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2022, 1, 2⟩ ⟨2022, 6, 1⟩ = .ja := by decide +kernel
example : zusammenzaehlen .ja .nein ⟨2021, 6, 1⟩ ⟨2026, 6, 1⟩ = .offen ∧ zusammenzaehlen .nein .nein ⟨2026, 6, 1⟩ ⟨2021, 6, 1⟩ = .offen := by
  decide +kernel
example : zusammenzaehlen .ja .nein ⟨1999, 6, 1⟩ ⟨2000, 6, 1⟩ = .offen := by decide +kernel
example : paragraf3Anwendbar ⟨2022, 1, 1⟩ .nein = .offen ∧ paragraf3Anwendbar ⟨2022, 1, 2⟩ .nein = .ja ∧
    paragraf3Anwendbar ⟨2026, 1, 2⟩ .ja = .offen ∧ paragraf3Anwendbar ⟨2026, 1, 2⟩ .offen = .offen := by decide +kernel

/-- Veröffentlicht werden nur Förderungen ohne Ausschluss und ohne Hinderungsgrund; jeder der vier Gründe schließt aus. -/
example : veroeffentlichungPflicht ⟨2026, 3, 2⟩ .nein .nein .nein = .ja := by decide +kernel
example : veroeffentlichungPflicht ⟨2026, 3, 2⟩ .nein .ja .nein = .nein := by decide +kernel
example : veroeffentlichungPflicht ⟨2026, 3, 2⟩ .nein .nein .ja = .nein := by decide +kernel
example : veroeffentlichungPflicht ⟨2021, 3, 2⟩ .nein .nein .nein = .offen := by decide +kernel
example : veroeffentlichungPflicht ⟨2021, 3, 2⟩ .nein .ja .nein = .offen := by decide +kernel
example : veroeffentlichungPflicht ⟨2026, 3, 2⟩ .ja .ja .nein = .offen := by decide +kernel
example : veroeffentlichungAusgeschlossen .ja .nein .nein .nein = .ja := by decide +kernel
example : veroeffentlichungAusgeschlossen .nein .ja .nein .nein = .ja := by decide +kernel
example : veroeffentlichungAusgeschlossen .nein .nein .ja .nein = .ja := by decide +kernel
example : veroeffentlichungAusgeschlossen .nein .nein .nein .ja = .ja := by decide +kernel
example : veroeffentlichungAusgeschlossen .nein .nein .nein .nein = .nein := by decide +kernel
example : veroeffentlichungAusgeschlossen .nein .nein .nein .offen = .offen := by decide +kernel

/-- § 18 Abs 4: Für eine Auszahlung vor 2022 oder eine alte Zusage sagt das Modell weder „zugänglich“ noch „zu löschen“; eine
    Veröffentlichung vor der Auszahlung ist unmöglich. -/
example : loeschungVeroeffentlichung ⟨2015, 5, 1⟩ .nein ⟨2015, 6, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel
example : loeschungVeroeffentlichung ⟨2026, 3, 2⟩ .ja ⟨2026, 6, 1⟩ ⟨2034, 1, 1⟩ = .offen := by decide +kernel
example : zugaenglichPflicht ⟨2015, 5, 1⟩ .nein ⟨2015, 6, 1⟩ ⟨2015, 7, 1⟩ = .offen := by decide +kernel
example : zugaenglichPflicht ⟨2026, 3, 2⟩ .offen ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = .offen := by decide +kernel
example : zugaenglichPflicht ⟨2026, 3, 2⟩ .nein ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ = .offen := by decide +kernel

/-- Zwei Auszahlungen mit gleichem Gegenstand im Abstand von knapp zwei Jahren zählen zusammen, ab dem Tag danach nicht mehr. -/
theorem tirftg_zusammenrechnung_zwei_jahre : zusammenzaehlen .ja .nein ⟨2026, 6, 1⟩ ⟨2028, 5, 31⟩ = .ja ∧
    zusammenzaehlen .ja .nein ⟨2026, 6, 1⟩ ⟨2028, 6, 2⟩ = .nein := by decide +kernel

/-- Vor der Veröffentlichung besteht keine Pflicht zur Zugänglichkeit, ab dem Tag selbst schon. -/
example : zugaenglichPflicht ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = .nein := by decide +kernel
example : zugaenglichPflicht ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = .ja := by decide +kernel

/-- Zugänglich bis 31. Mai 2028, nicht mehr ab 2. Juni 2028; gelöscht wird sieben Jahre nach der Veröffentlichung. -/
example : zugaenglichPflicht ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2028, 5, 31⟩ = .ja := by decide +kernel
example : zugaenglichPflicht ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2028, 6, 2⟩ = .nein := by decide +kernel
example : loeschungVeroeffentlichung ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ = .nein := by decide +kernel
example : loeschungVeroeffentlichung ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ = .ja := by decide +kernel
example : loeschungVeroeffentlichung ⟨2026, 3, 2⟩ .nein ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ = .offen := by decide +kernel

/-- Die Vollständigkeitserklärung für 2025 ist am 1. März 2026 fällig, einem Sonntag: es endet zwischen dem 1. und dem 2. März 2026. -/
example : vollstaendigkeitTirol 2025 = Ende.offen (AVG.Fristen.tagNr 2026 3 1) (AVG.Fristen.tagNr 2026 3 2) := by decide +kernel
example : vollstaendigkeitTirol 2026 = Ende.am (AVG.Fristen.tagNr 2027 3 1) := by decide +kernel

/-- Zehn Jahre nach dem 1. Juni 2016 ist der 1. Juni 2026 (Montag): am Tag selbst offen, am Tag danach fällig. -/
example : loeschungNachAbwicklung ⟨2016, 6, 1⟩ ⟨2026, 5, 31⟩ .nein = .nein := by decide +kernel
example : loeschungNachAbwicklung ⟨2016, 6, 1⟩ ⟨2026, 6, 1⟩ .nein = .offen := by decide +kernel
example : loeschungNachAbwicklung ⟨2016, 6, 1⟩ ⟨2026, 6, 2⟩ .nein = .ja := by decide +kernel
example : loeschungNachAbwicklung ⟨2016, 6, 1⟩ ⟨2026, 6, 2⟩ .ja = .nein := by decide +kernel

/-! ## Zuordnung der übrigen Stellen

@nicht-modelliert 20000530/p1/abs1: Zweck und Ziele; keine Frist und keine Rechtsfolge, die rechnerisch wäre.
@nicht-modelliert 20000530/p3/abs1/satz1: Bereitstellung der Anwendung zur Abfrage; keine Frist.
@nicht-modelliert 20000530/p3/abs1/lita: Name oder Bezeichnung der Begünstigten in der Abfrage; Inhalt, keine Frist.
@nicht-modelliert 20000530/p3/abs1/litb: Postleitzahl und Gemeinde der Begünstigten; Inhalt, keine Frist.
@nicht-modelliert 20000530/p3/abs1/litc: Art, Gegenstand und Höhe; Zusammenrechnung ist modelliert (Satz 1 lit c), die Angabe selbst nicht.
@nicht-modelliert 20000530/p3/abs1/litd: Gesamtinvestitionssumme als Angabe; Inhalt, keine Frist.
@nicht-modelliert 20000530/p3/abs5: Kredite: gleiche Fristen wie Abs 1 bis 4, die ausbezahlte Kreditsumme ist Eingabe; nicht gerechnet.
@nicht-modelliert 20000530/p12/abs1: Pflicht, vor Erlassung eines Programms die Leistungsangebote abzufragen; keine Tagesfrist im Text.
@nicht-modelliert 20000530/p12/abs2: Pflicht, Leistungsangebote „ehestmöglich“ zu erfassen und laufend aktuell zu halten; keine Tagesfrist.
@nicht-modelliert 20000530/p13/abs2: Jahresbetrag einer länger laufenden Leistung (Wahlrecht, Monatsfrist nach dem Kalenderjahr); Zählweise nicht geregelt, siehe Kopf.
@nicht-modelliert 20000530/p13/abs3: Verfahren der Mitteilung (Verweise auf das TDBG 2012); keine Frist.
@nicht-modelliert 20000530/p15/abs1: Datenkategorien und Zwecke der Verarbeitung; keine Frist.
@nicht-modelliert 20000530/p15/abs3: Datensicherheitsmaßnahmen; keine Frist.
@nicht-modelliert 20000530/p15/abs4: Ergänzungsregister für Leistungsempfänger ohne Stammzahl; keine Frist.
@nicht-modelliert 20000530/p18/abs1: Inkrafttreten am 1. Jänner 2013 (Übergang, im Jahr 2027 ohne Wirkung).
@nicht-modelliert 20000530/p18/abs2: Erste Veröffentlichung 2014 für 2013 (abgeschlossener Übergang).
@nicht-modelliert 20000530/p18/abs3: Übermittlung für 2021 bis 31. Juli 2022 (abgeschlossener Übergang).
-/

end AustrianLawLean.TirFTG.Fristen
