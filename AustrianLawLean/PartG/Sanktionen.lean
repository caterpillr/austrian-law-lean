import AustrianLawLean.PartG.Meldung
import AustrianLawLean.PartG.Wahlwerbung

/-!
# Geldbußen und Verwaltungsstrafen nach dem Parteiengesetz (§§ 10a, 12, 12a, 12b, 15a PartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteiengesetz 2012 (PartG), BGBl. I Nr. 56/2012, § 10a (`NOR40245741`), § 12
(`NOR40245752`), § 12a (`NOR40245757`), § 12b (`NOR40245758`), § 15a (`NOR40245759`). Eine Abfrage mit `--datum 2030-01-01` liefert für alle fünf Bestimmungen
dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Euro-Beträge in diesen Bestimmungen (50 000, 20 000, 15 000, 10 000, 7 500, 2 500 Euro) sind in § 14 Abs 2 PartG nicht genannt und stehen deshalb mit dem Wortlaut.

Zitate:
* **§ 12 Abs 2 Satz 1 PartG:** „Wurden im Rechenschaftsbericht unrichtige oder unvollständige Angaben gemacht oder fehlen im Rechenschaftsbericht Angaben, die nach § 4 Abs. 3 oder § 5 auszuweisen gewesen wären und konnten diese Mängel weder durch die politische Partei noch durch die Erhebungen des Rechnungshofs beseitigt werden, oder hat die betroffene Partei die Frist gemäß § 10 Abs. 4 ungenutzt verstreichen lassen, ist bei Verstoß gegen § 4 Abs. 3 oder § 5 Abs. 1 oder gegen § 5 Abs. 3 bis 5 oder gegen § 5 Abs. 5b oder gegen § 5 Abs. 6 oder Abs. 6a oder gegen § 7 Abs. 1 bis 3 eine Geldbuße je nach Schwere des Vergehens in der Höhe von bis zu € 50.000,- zu verhängen.“
* **§ 12 Abs 3 PartG:** „Hat eine politische Partei Spenden unter Verstoß gegen § 5 Abs. 4a Z 3 nicht ausgewiesen oder entgegen § 6 Abs. 2 oder Abs. 3 nicht gemeldet oder unter Verstoß gegen § 6 Abs. 1a oder § 6 Abs. 5 oder § 6 Abs. 6 angenommen und nicht gemäß § 6 Abs. 7 rückerstattet oder weitergeleitet, ist über sie eine Geldbuße je nach Schwere des Vergehens bis zum Dreifachen des erlangten Betrages, mindestens jedoch in der Höhe des erlangten Betrages, zu verhängen. Eine Geldbuße wegen eines Verstoßes gegen § 6 Abs. 2 ist nicht zu verhängen, wenn die Spende richtig und vollständig im Rechenschaftsbericht gemäß § 5 Abs. 4a Z 3 ausgewiesen wird und die nach § 6 Abs. 2 zu meldende Spende, den Betrag von € 2.500,- nicht übersteigt.“
* **§ 12 Abs 5 PartG:** „Hat eine politische Partei den Wahlwerbungsbericht entgegen § 4 Abs. 2 oder den Rechenschaftsbericht entgegen § 5 Abs. 7 nicht fristgerecht übermittelt, ist eine Geldbuße von bis zu € 50.000,- zu verhängen. Hat die politische Partei den Wahlwerbungsbericht oder den Rechenschaftsbericht auch nach Verhängung einer Geldbuße nach dem vorstehenden Satz nicht dem Rechnungshof übermittelt, reduziert sich die Auszahlung der Parteienförderung gemäß Parteien-Förderungsgesetz 2012, BGBl. I Nr. 57/2012 für das laufende Kalenderjahr um den dreihundertfünfundsechzigsten Teil pro Tag bis zur Übermittlung des Wahlwerbungsberichts oder Rechenschaftsberichts.“
* **§ 12a Abs 2 PartG:** „Wer vorsätzlich 1. eine Spende entgegen § 5 Abs. 4 nicht ausweist oder entgegen § 6 Abs. 2 oder Abs. 3 nicht meldet, oder 2. eine Spende, die gemäß § 6 Abs. 7 an den Rechnungshof weiterzuleiten ist, behält, oder 3. eine erhaltene Spende zur Umgehung von § 6 Abs. 1a, Abs. 2, Abs. 3, Abs. 5 oder Abs. 6 Z 9 in Teilbeträge zerlegt und verbucht oder verbuchen lässt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu € 20.000,- zu bestrafen. Darüber hinaus ist auf den Verfall der den erlaubten Betrag übersteigenden Summe der Spende zu erkennen.“
* **§ 12a Abs 3 PartG:** „Wer vorsätzlich als Spender eine Spende zur Umgehung von § 6 Abs. 5 in Teilbeträge zerlegt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu € 15.000,- zu bestrafen. Darüber hinaus ist auf den Verfall der den erlaubten Betrag übersteigenden Summe der Spende zu erkennen.“
* **§ 12a Abs 4 PartG:** „Wer vorsätzlich 1. unrichtige Angaben über die Erträge und Aufwendungen oder über das Vermögen einer politischen Partei in einem Rechenschaftsbericht bewirkt oder einen unrichtigen Rechenschaftsbericht an den Rechnungshof übermittelt, um die Offenlegung oder Ausweisung von Mitteln der politischen Partei oder des Vermögens der politischen Partei im Rechenschaftsbericht zu umgehen, wobei der Fehlbetrag mindestens € 50.000,- erreicht, oder 2. um die Offenlegung oder Ausweisung von Mitteln der politischen Partei oder des Vermögens der politischen Partei im Rechenschaftsbericht zu umgehen einen Spender anweist, eine Spende zur Unterstützung einer politischen Partei an einen anderen Rechtsträger als die politische Partei zu leisten, wobei die Spende in einem Kalenderjahr den Betrag von € 7.500,- übersteigt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu € 50.000,- zu bestrafen.“
* **§ 12a Abs 5 PartG:** „Wer als für die Übereinstimmung abgegebener Erklärungen mit den Vorschriften über die Rechenschaftspflicht verantwortlicher Beauftragter vorsätzlich unrichtige Angaben für den Rechenschaftsbericht macht, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu € 10.000,- zu bestrafen.“
* **§ 10a Abs 2 PartG:** „Hat ein Personenkomitee ohne vorangehende Registrierung beim Rechnungshof eine politische Partei, einen Abgeordneten oder einen Wahlwerber, der auf einem von der politischen Partei eingebrachten Wahlvorschlag kandidiert, materiell unterstützt, so sind deren Proponenten mit einer Geldstrafe bis zur Höhe des dreifachen Wertes der Unterstützungsleistung zu bestrafen.“
* **§ 12b Abs 2 PartG:** „Die Verhängung einer Geldbuße nach diesem Bundesgesetz ist nur binnen einer Frist von drei Jahren zulässig, wobei der Lauf der Frist mit jenem Datum beginnt, zu dem der Rechenschaftsbericht über den Zeitraum, in dem das verbotene Verhalten beendet oder die Unterlassung des gebotenen Verhaltens begonnen wurde, gemäß § 5 Abs. 7 letzter Satz erster Fall an den Rechnungshof zu übermitteln ist.“
* **§ 12b Abs 3 PartG:** „Rechtskräftig verhängte Geldbußen gemäß § 12 werden zur Einbringung von den Auszahlungen nach dem Parteien-Förderungsgesetz 2012, BGBl. I Nr. 57/2012, in Abzug gebracht.“
* **§ 15a Abs 3 PartG:** „Hinsichtlich Verwaltungsstrafen und Geldbußen sind auf Sachverhalte, die vor Inkrafttreten des Bundesgesetzes in der Fassung BGBl. I Nr. 125/2022 verwirklicht wurden, die §§ 10 Abs 6 bis 8 und § 12 in der Fassung BGBl. I Nr. 247/2021 anzuwenden. Die §§ 12, 12a und 12b in der Fassung BGBl. I Nr. 125/2022 sind auf Sachverhalte anzuwenden, die nach 1.1. 2023 verwirklicht wurden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PartG 2012 §12" --gericht Vwgh` (zwei Treffer, beide zur Fassung vor 2023) und `ris.py judikatur "PartG 2012 §6" --gericht Vwgh --text` (18 Treffer, die ersten zehn gelesen); `--gericht Bvwg` und `--gericht Vfgh` ohne Treffer. Alle Rechtssätze betreffen die alte Zählung (§ 10 Abs 6 und 7 aF, heute § 12).
* **VwGH Ro 2023/03/0029** (ECLI:AT:VWGH:2023:RO2023030029.J10): „Das Verfahren zur Verhängung einer Geldbuße nach dem PartG 2012 ist nicht als Strafverfahren zu qualifizieren. Die Verhängung einer Geldbuße setzt auch kein Verschulden voraus“. Das Modell fragt bei der Geldbuße deshalb nicht nach Vorsatz; bei den Verwaltungsstrafen des § 12a fragt es danach, weil der Wortlaut „vorsätzlich“ verlangt. Dass diese Rechtssätze zur alten Zählung auf den heutigen § 12 übertragbar sind, ist Anwendung, nicht Rechtssatz.
* **VwGH Ro 2023/03/0029** (ECLI:AT:VWGH:2023:RO2023030029.J12): „Einem Gesetzgeber, dessen explizites Regelungsziel die Erhöhung der Transparenz und die Effektivierung der diesbezüglichen Vorschriften durch Schaffung wirksamer Sanktionsmechanismen war, kann nicht unterstellt werden“, dass keine Geldbuße zu verhängen wäre, wenn die Partei von einer Spende keine Kenntnis hatte; die Geldbuße trifft die Partei auch ohne Kenntnis (dort: Nichtausweis einer Spende im Rechenschaftsbericht).

## Befunde

* **Der Rahmen der Geldbuße für unzulässige Spenden hat einen Mindestbetrag (`spende_rahmen_wohlgeformt`), aber nur für die Partei, die die Spende nicht abwickelt (`geldbusse_nur_ohne_abwicklung`):** Anders als bei den Mängeln im Rechenschaftsbericht („bis zu € 50.000,-“) reicht die Geldbuße nach § 12 Abs 3 vom einfachen bis zum Dreifachen des erlangten Betrages; sie kann nicht unter dem erlangten Betrag liegen. Der Tatbestand verlangt für das Annehmen
  nach § 6 Abs 1a, 5 oder 6 aber, dass die Spende „nicht gemäß § 6 Abs. 7 rückerstattet oder weitergeleitet“ wurde; wer fristgerecht rückerstattet oder an den Rechnungshof weiterleitet, wird nach § 12 Abs 3 nicht bestraft (§ 6 Abs 7: Weiterleitung mit sanktionsbefreiender Wirkung). Die Auslegung, dass dieses Merkmal nur zum Annehmen gehört und nicht zum Nichtausweisen oder
  Nichtmelden, ist Lesart (Grammatik des Satzes, keine Rechtsprechung).
* **Eine richtig ausgewiesene kleine Spende bleibt für den Meldeverstoß ohne Geldbuße (`meldeverstoss_beispiele`):** Wer eine zu meldende Spende nicht meldet, bekommt nach § 12 Abs 3 Satz 2 keine Geldbuße, wenn sie bis 2 500 Euro beträgt und im Rechenschaftsbericht richtig ausgewiesen ist; über 2 500 Euro hilft das Ausweisen nicht. Die Verwaltungsstrafe nach § 12a Abs 2 Z 1 für vorsätzliches Nichtmelden
  (`strafe`) ist davon unberührt: Satz 2 spricht nur von der Geldbuße.
* **Die Kürzung der Parteienförderung läuft pro Tag und ist nach 365 Tagen die ganze Förderung (`kuerzung_ganzes_jahr`, `kuerzung_mono`):** Der 365. Teil pro Tag der Verspätung, auf ganze Cent abgerundet. Eine Obergrenze nennt § 12 Abs 5 nicht; mit höchstens 365 Tagen bleibt die Kürzung unter der Förderung (`kuerzung_le`).
* **§ 15a Abs 3 ordnet für den 1. Jänner 2023 keine Fassung an (`luecke_am_1_1_2023`):** § 15a Abs 3 wendet die alte Fassung auf Sachverhalte „vor Inkrafttreten“ (1. Jänner 2023, § 16 Abs 11) an und die neue auf solche „nach 1.1. 2023“; der Sachverhalt am 1. Jänner 2023 selbst steht in keinem der beiden Sätze. Das Modell liefert dafür `ungeregelt`, nicht eine der beiden Fassungen. Die neue Fassung ist am 1. Jänner 2023 in Kraft (§ 16 Abs 11), und für Verwaltungsstrafen richtet sich die Strafe nach dem Recht zur Tatzeit (§ 1 Abs 2 VStG); beides spricht dafür, dass für diesen Tag die neue Fassung gilt, ist aber nicht
  in § 15a Abs 3 gesagt. Praktisch liegt der Tag lange zurück; er zeigt aber, wie ein Wortlaut eine Lücke lassen kann.
* **Die Frist für die Geldbuße läuft vom Berichtstermin, nicht von der Tat (`geldbusse_frist_beispiel`):** Wurde das verbotene Verhalten im Berichtsjahr 2026 beendet, ist der Termin der 30. September 2027 und die Geldbuße nach dem Modell nur bis zum 30. September 2030 zulässig, unabhängig davon, wann im Jahr 2026 es geschah. Das ist eine Lesart:
  § 12b Abs 2 sagt, der Lauf der Frist „beginnt mit jenem Datum“; zählt der 30. September 2027 selbst mit, endet die Frist am 29. September 2030. Das Modell rechnet wie bei einer Frist „nach“ einem Ereignis (§ 902 Abs 2 ABGB, wie `Datum.plusJahre`).

## Nicht modelliert

* Die Höhe der Geldbuße im Einzelfall („je nach Schwere des Vergehens“): Ermessen des Unabhängigen Parteien-Transparenz-Senats; das Modell liefert den Rahmen. Die Strafbemessung nach § 19 VStG (§ 12a Abs 6), die Verfolgungs- und Strafbarkeitsverjährung nach § 31 VStG (§ 12b Abs 1), die Zuständigkeit (§ 11) und das Verfahren (§ 10 Abs 4 bis 8).
* Die Geldbuße gegen nahestehende Organisationen und Gliederungen mit Rechtspersönlichkeit (§ 12 Abs 2 Satz 3, Abs 3 Satz 3): Die Höhe ist gleich, das Modell gibt keinen Adressaten an.
* Die Voraussetzungen des Mangels („konnten diese Mängel weder durch die politische Partei noch durch die Erhebungen des Rechnungshofs beseitigt werden“, § 12 Abs 2) und der Fehlbetrag (§ 12a Abs 4 Z 1): `Delikt` nimmt den Fehlbetrag als Eingabe. Der Verfall nach § 12a Abs 2a (Abgeordneter oder Wahlwerber meldet der Partei eine Spende nicht) kommt als `Delikt.verfallAbgeordneter` ohne Geldstrafe, mit der Ausnahme des Satzes 2 (richtig und vollständig im Rechenschaftsbericht nach § 5 Abs 4a Z 3 ausgewiesen).
  Die Umgehungsabsicht („um ... zu umgehen“, § 12a Abs 2 Z 3, Abs 3, Abs 4) steckt in der Eingabe `vorsaetzlich`; das Modell trennt Vorsatz und Absicht nicht.
* Die Frist nach § 12b Abs 2 rechnet das Modell mit `Datum.plusJahre` (Lesart, siehe Befund); das PartG ordnet keine Berechnung an.
* Die Registrierung der Personenkomitees beim Rechnungshof (§ 10a Abs 1) und der Widerspruch der Partei: Das Modell kennt nur die Strafe für die Unterstützung ohne vorangehende Registrierung (Abs 2); ob registriert ist, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Sanktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.PartG.Meldung
open AustrianLawLean.PartG.Wahlwerbung

/-! ## Geldbußen (§ 12 PartG) -/

/-- Die Geldbuße nach § 12 PartG, als Rahmen in Cent: `keine` (der Tatbestand führt nicht zu einer Geldbuße) oder `rahmen mindest hoechst` (zu verhängen zwischen Mindest- und Höchstbetrag; Mindestbetrag 0 heißt „bis zu“). -/
inductive Geldbusse where
  | keine
  | rahmen (mindest hoechst : Nat)
  deriving DecidableEq, Repr

/-- § 12 Abs 3 Satz 1 PartG: der Rahmen der Geldbuße für unzulässig angenommene, nicht ausgewiesene oder nicht gemeldete Spenden: mindestens der erlangte Betrag, höchstens das Dreifache. Für angenommene Spenden gilt er nur, wenn sie
    nicht gemäß § 6 Abs 7 rückerstattet oder weitergeleitet wurden (`geldbusseAngenommen`). -/
def geldbusseSpende (erlangt : Nat) : Geldbusse := .rahmen erlangt (3 * erlangt)

/-- § 12 Abs 3 Satz 1 PartG für eine unter Verstoß gegen § 6 Abs 1a, 5 oder 6 angenommene Spende: eine Geldbuße gibt es nur, wenn die Spende nicht gemäß § 6 Abs 7 rückerstattet oder weitergeleitet wurde (`abgewickelt`);
    sonst `keine` (sanktionsbefreiende Wirkung). Lesart: Das Merkmal „und nicht ... rückerstattet oder weitergeleitet“ gehört zum Annehmen, nicht zum Nichtausweisen oder Nichtmelden. -/
def geldbusseAngenommen (erlangt : Nat) (abgewickelt : Bool) : Geldbusse :=
  if abgewickelt then .keine else geldbusseSpende erlangt

/-- § 12 Abs 3 Satz 1 und 2 PartG für den Verstoß gegen die Meldepflicht des § 6 Abs 2: keine Geldbuße, wenn die Spende im Rechenschaftsbericht richtig und vollständig ausgewiesen ist (§ 5 Abs 4a Z 3) und 2 500 Euro nicht übersteigt;
    sonst der Rahmen nach Satz 1. -/
def geldbusseMeldeverstoss (erlangt : Nat) (richtigAusgewiesen : Bool) : Geldbusse :=
  if richtigAusgewiesen && decide (erlangt ≤ 250000) then .keine else geldbusseSpende erlangt

/-- § 12 Abs 2 PartG: Geldbuße für unrichtige, unvollständige oder fehlende Angaben im Rechenschaftsbericht: bis zu 50 000 Euro. -/
def geldbusseBericht : Geldbusse := .rahmen 0 5000000

/-- § 12 Abs 5 Satz 1 PartG: Geldbuße für die nicht fristgerechte Übermittlung des Wahlwerbungsberichts oder des Rechenschaftsberichts: bis zu 50 000 Euro. -/
def geldbusseVerspaetung : Geldbusse := .rahmen 0 5000000

/-- § 12 Abs 4 PartG: Geldbuße für die Überschreitung der Höchstsumme der Wahlwerbungsaufwendungen `h` um `u` (Cent): keine bei `u = 0`, sonst bis zur Höchstgrenze der Staffel (`Wahlwerbung.rahmenGeldbusse`). -/
def geldbusseWahlwerbung (h u : Nat) : Geldbusse :=
  if u = 0 then .keine else .rahmen 0 (rahmenGeldbusse h u)

/-- § 12 Abs 5 Satz 2 PartG: Die Kürzung der Auszahlung der Parteienförderung für das laufende Kalenderjahr um den 365. Teil pro Tag bis zur Übermittlung (Cent, auf ganze Cent abgerundet). Voraussetzung (nicht Teil der Funktion): Die Partei hat den
    Bericht „auch nach Verhängung einer Geldbuße“ nach Satz 1 nicht übermittelt. Eine Obergrenze nennt das Gesetz nicht; bei mehr als 365 Tagen wäre die Kürzung größer als die Jahresförderung (`kuerzungFoerderung 100000000 366 = 100273972`). -/
def kuerzungFoerderung (jahresfoerderung tage : Nat) : Nat := jahresfoerderung * tage / 365

/-- § 12b Abs 3 PartG: Rechtskräftige Geldbußen werden von den Auszahlungen nach dem Parteien-Förderungsgesetz in Abzug gebracht: abgezogen wird höchstens die Auszahlung; der Rest der Geldbuße bleibt offen (Lesart:
    das Gesetz sagt nur „zur Einbringung ... in Abzug gebracht“). -/
def abzugVonFoerderung (auszahlung geldbusse : Nat) : Nat := min auszahlung geldbusse

/-- § 12b Abs 2 PartG: Letzter Tag, an dem eine Geldbuße verhängt werden darf, wenn das verbotene Verhalten im Berichtsjahr `j` beendet wurde: drei Jahre ab dem Tag, zu dem der Rechenschaftsbericht für `j` ohne Nachfrist
    zu übermitteln ist (30. September des Folgejahres, § 5 Abs 7). Lesart: `Datum.plusJahre` (wie eine Frist „nach“ einem Ereignis, § 902 Abs 2 ABGB); zählt der Tag selbst mit, wäre das Ende einen Tag früher (siehe Befund). -/
def geldbusseFristEnde (berichtsjahr : Nat) : Datum := (rechenschaftsberichtFrist berichtsjahr).plusJahre 3

/-- § 12b Abs 2 PartG: Die Verhängung ist zulässig, wenn der Bescheid spätestens am Fristende erlassen wird. -/
def geldbusseZulaessig (berichtsjahr : Nat) (bescheid : Datum) : Bool := bescheid.le (geldbusseFristEnde berichtsjahr)

/-! ## Verwaltungsstrafen (§ 12a PartG, § 10a Abs 2 PartG) -/

/-- Die Rechtsfolge der Verwaltungsstrafe nach § 12a PartG: der Verfall. -/
inductive Verfall where
  /-- Kein Verfall. -/
  | keiner
  /-- § 12a Abs 2 Satz 2, Abs 3 Satz 2: Verfall der den erlaubten Betrag übersteigenden Summe der Spende. -/
  | uebererlaubterBetrag
  /-- § 12a Abs 2a: Verfall eines der Spende entsprechenden Geldbetrags. -/
  | spendenbetrag
  deriving DecidableEq, Repr

/-- Der Ausgang einer Prüfung nach § 12a PartG: der Tatbestand ist nicht erfüllt (`nichtStrafbar`, nicht „straflos erlaubt“), oder es ist eine Geldstrafe bis zum Höchstbetrag (Cent) und gegebenenfalls Verfall vorgesehen. -/
inductive Strafe where
  | nichtStrafbar
  | strafe (hoechstGeldstrafe : Nat) (verfall : Verfall)
  deriving DecidableEq, Repr

/-- Die Tatbestände des § 12a PartG und des § 10a Abs 2 PartG mit den Tatsachen, die der Wortlaut für die Höhe oder die Strafbarkeit verlangt. Beträge in Cent. -/
inductive Delikt where
  /-- § 12a Abs 2 Z 1 bis 3: Spende nicht ausgewiesen oder nicht gemeldet, weiterzuleitende Spende behalten oder Spende zerlegt (Partei, Gliederung, Wahlwerber). -/
  | spendeNichtAusgewiesenBehaltenZerlegt
  /-- § 12a Abs 2a: ein Abgeordneter oder Wahlwerber meldet eine Spende seiner Partei nicht (kein Vorsatzerfordernis im Wortlaut); `richtigAusgewiesen`: die Spende ist richtig und vollständig im Rechenschaftsbericht nach § 5 Abs 4a Z 3 ausgewiesen
      (Satz 2: dann kein Verfall). -/
  | verfallAbgeordneter (richtigAusgewiesen : Bool)
  /-- § 12a Abs 3: ein Spender zerlegt eine Spende zur Umgehung des Spendenlimits. -/
  | spenderZerlegt
  /-- § 12a Abs 4 Z 1: unrichtiger Rechenschaftsbericht mit Umgehungsabsicht; `fehlbetrag` muss mindestens 50 000 Euro erreichen. -/
  | unrichtigerBericht (fehlbetrag : Nat)
  /-- § 12a Abs 4 Z 2: Spender wird angewiesen, an einen anderen Rechtsträger zu spenden; die Spende muss im Kalenderjahr 7 500 Euro übersteigen. -/
  | spendeUmgeleitet (spendeImJahr : Nat)
  /-- § 12a Abs 5: der Beauftragte macht unrichtige Angaben für den Rechenschaftsbericht. -/
  | beauftragterUnrichtig
  /-- § 10a Abs 2: Personenkomitee ohne Registrierung unterstützt materiell (Wert der Unterstützungsleistung). -/
  | komiteeOhneRegistrierung (unterstuetzung : Nat)
  deriving DecidableEq, Repr

/-- § 12a und § 10a Abs 2 PartG: Die Strafe für ein Delikt. `vorsaetzlich` gilt für die Tatbestände, die „vorsätzlich“ verlangen (§ 12a Abs 2, 3, 4 und 5); ohne Vorsatz `nichtStrafbar`. Der Verfall nach Abs 2a und die Strafe nach
    § 10a Abs 2 verlangen im Wortlaut keinen Vorsatz. Die Schwellen der Abs 4 Z 1 und Z 2 (Fehlbetrag mindestens 50 000 Euro, Spende über 7 500 Euro) gehören zum Tatbestand. -/
def strafe (vorsaetzlich : Bool) : Delikt → Strafe
  | .spendeNichtAusgewiesenBehaltenZerlegt => if vorsaetzlich then .strafe 2000000 .uebererlaubterBetrag else .nichtStrafbar
  | .verfallAbgeordneter richtigAusgewiesen => if richtigAusgewiesen then .nichtStrafbar else .strafe 0 .spendenbetrag
  | .spenderZerlegt => if vorsaetzlich then .strafe 1500000 .uebererlaubterBetrag else .nichtStrafbar
  | .unrichtigerBericht fehlbetrag => if vorsaetzlich && decide (5000000 ≤ fehlbetrag) then .strafe 5000000 .keiner else .nichtStrafbar
  | .spendeUmgeleitet s => if vorsaetzlich && decide (750000 < s) then .strafe 5000000 .keiner else .nichtStrafbar
  | .beauftragterUnrichtig => if vorsaetzlich then .strafe 1000000 .keiner else .nichtStrafbar
  | .komiteeOhneRegistrierung w => .strafe (3 * w) .keiner

/-! ## Übergangsrecht (§ 15a Abs 3 PartG) -/

/-- Welche Fassung der Sanktionsbestimmungen (§§ 12, 12a, 12b) auf einen Sachverhalt anzuwenden ist (§ 15a Abs 3). -/
inductive Fassung where
  /-- Fassung BGBl. I Nr. 247/2021 (Sachverhalt vor 1. 1. 2023). -/
  | bglI247_2021
  /-- Fassung BGBl. I Nr. 125/2022 (Sachverhalt nach 1. 1. 2023). -/
  | bglI125_2022
  /-- § 15a Abs 3 ordnet keine Fassung an (Sachverhalt genau am 1. 1. 2023); die neue Fassung ist an diesem Tag in Kraft (§ 16 Abs 11), siehe Befund. -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- § 15a Abs 3 PartG: Sachverhalte vor dem 1. Jänner 2023 nach der alten, Sachverhalte nach dem 1. Jänner 2023 nach der neuen Fassung; der 1. Jänner 2023 selbst fällt nach dem Wortlaut in keinen der beiden Sätze: `ungeregelt`. -/
def anzuwendendeFassung (sachverhalt : Datum) : Fassung :=
  if sachverhalt.lt ⟨2023, 1, 1⟩ then .bglI247_2021
  else if (⟨2023, 1, 1⟩ : Datum).lt sachverhalt then .bglI125_2022
  else .ungeregelt

/-! ## Sätze -/

/-- Der Rahmen der Geldbuße für unzulässige Spenden ist wohlgeformt und hat einen Mindestbetrag: Mindestbetrag der erlangte Betrag, Höchstbetrag das Dreifache; der Mindestbetrag überschreitet den Höchstbetrag nie. (ausgewiesen: entfaltet die Definition) -/
theorem spende_rahmen_wohlgeformt (e : Nat) :
    geldbusseSpende e = .rahmen e (3 * e) ∧ e ≤ 3 * e := by
  constructor
  · rfl
  · omega

/-- Wer die angenommene Spende nach § 6 Abs 7 rückerstattet oder weiterleitet, bekommt keine Geldbuße nach Abs 3; wer das unterlässt, den Rahmen vom einfachen bis zum Dreifachen des erlangten Betrages. (ausgewiesen: entfaltet die Definition) -/
theorem geldbusse_nur_ohne_abwicklung (e : Nat) :
    geldbusseAngenommen e true = .keine ∧ geldbusseAngenommen e false = .rahmen e (3 * e) := by
  simp [geldbusseAngenommen, geldbusseSpende]

/-- Mit der Ausnahme des Abs 3 Satz 2 gibt es nur dann keine Geldbuße, wenn die Spende richtig ausgewiesen ist und 2 500 Euro nicht übersteigt; sonst gilt der volle Rahmen. (ausgewiesen: entfaltet die Definition) -/
theorem meldeverstoss_keine_iff (e : Nat) (a : Bool) :
    geldbusseMeldeverstoss e a = .keine ↔ a = true ∧ e ≤ 250000 := by
  unfold geldbusseMeldeverstoss geldbusseSpende
  by_cases h : e ≤ 250000 <;> cases a <;> simp [h]

/-- Die Kürzung wächst mit der Dauer der Verspätung. -/
theorem kuerzung_mono (f : Nat) {t u : Nat} (h : t ≤ u) : kuerzungFoerderung f t ≤ kuerzungFoerderung f u :=
  Nat.div_le_div_right (Nat.mul_le_mul_left f h)

/-- Nach 365 Tagen ist die ganze Jahresförderung gekürzt (der 365. Teil mal 365). (ausgewiesen: entfaltet die Definition) -/
theorem kuerzung_ganzes_jahr (f : Nat) : kuerzungFoerderung f 365 = f := by
  simp [kuerzungFoerderung]

/-- Mit höchstens 365 Tagen Verspätung übersteigt die Kürzung die Jahresförderung nie. -/
theorem kuerzung_le (f t : Nat) (h : t ≤ 365) : kuerzungFoerderung f t ≤ f := by
  have := kuerzung_mono f h
  rw [kuerzung_ganzes_jahr] at this
  exact this

/-- Der Abzug von der Förderung übersteigt weder die Auszahlung noch die Geldbuße. (ausgewiesen: entfaltet die Definition) -/
theorem abzug_le (a g : Nat) : abzugVonFoerderung a g ≤ a ∧ abzugVonFoerderung a g ≤ g :=
  ⟨Nat.min_le_left a g, Nat.min_le_right a g⟩

/-- Am 1. Jänner 2023 gilt nach dem Wortlaut des § 15a Abs 3 keine der beiden Fassungen: `ungeregelt`; der Tag davor und der Tag danach sind geregelt. -/
theorem luecke_am_1_1_2023 :
    anzuwendendeFassung ⟨2022, 12, 31⟩ = .bglI247_2021 ∧ anzuwendendeFassung ⟨2023, 1, 1⟩ = .ungeregelt ∧
    anzuwendendeFassung ⟨2023, 1, 2⟩ = .bglI125_2022 := by
  decide

/-- Beispiele zur Geldbuße für Spenden: Eine Partei erlangt unzulässig 20 000 Euro und wickelt sie nicht ab: Geldbuße von 20 000 bis 60 000 Euro; wickelt sie ab (Rückerstattung oder Weiterleitung), keine. Beim Meldeverstoß mit 2 000 Euro, richtig ausgewiesen: keine Geldbuße; mit 3 000 Euro richtig ausgewiesen: der volle Rahmen;
    mit 2 000 Euro nicht ausgewiesen: der volle Rahmen. -/
theorem meldeverstoss_beispiele :
    geldbusseSpende 2000000 = .rahmen 2000000 6000000 ∧ geldbusseAngenommen 2000000 false = .rahmen 2000000 6000000 ∧ geldbusseAngenommen 2000000 true = .keine ∧
    geldbusseMeldeverstoss 200000 true = .keine ∧
    geldbusseMeldeverstoss 300000 true = .rahmen 300000 900000 ∧
    geldbusseMeldeverstoss 200000 false = .rahmen 200000 600000 := by
  decide

/-- Beispiele zu den übrigen Geldbußen: Mangel im Bericht und Verspätung bis 50 000 Euro; Überschreitung der Wahlwerbungsgrenze 2026 (9 234 680 Euro) um 765 320 Euro: bis zu 191 330 Euro; keine Überschreitung: keine Geldbuße. -/
theorem geldbussen_beispiele :
    geldbusseBericht = .rahmen 0 5000000 ∧ geldbusseVerspaetung = .rahmen 0 5000000 ∧
    geldbusseWahlwerbung 923468000 76532000 = .rahmen 0 19133000 ∧
    geldbusseWahlwerbung 923468000 0 = .keine := by
  decide

/-- Kürzung: Bei einer Jahresförderung von 1 000 000 Euro und 73 Tagen Verspätung werden 200 000 Euro gekürzt (73/365 = 1/5). Abzug einer Geldbuße von 50 000 Euro von einer Auszahlung von 30 000 Euro: 30 000 Euro, der Rest bleibt offen. -/
theorem kuerzung_beispiele :
    kuerzungFoerderung 100000000 73 = 20000000 ∧ abzugVonFoerderung 3000000 5000000 = 3000000 := by
  decide

/-- Die Frist für die Geldbuße bei Beendigung im Berichtsjahr 2026 endet am 30. September 2030: ein Bescheid vom 30. September 2030 ist zulässig, einer vom 1. Oktober 2030 nicht. -/
theorem geldbusse_frist_beispiel :
    geldbusseFristEnde 2026 = ⟨2030, 9, 30⟩ ∧ geldbusseZulaessig 2026 ⟨2030, 9, 30⟩ = true ∧
    geldbusseZulaessig 2026 ⟨2030, 10, 1⟩ = false := by
  decide

/-- Beispiele der Verwaltungsstrafen: Vorsätzliches Nichtmelden einer Spende: bis 20 000 Euro und Verfall; ohne Vorsatz nicht strafbar. Fehlbetrag 49 999 Euro: nicht strafbar (unter 50 000 Euro), 50 000 Euro: bis 50 000 Euro. Eine umgeleitete
    Spende von 7 500 Euro: nicht strafbar (nicht „über“ 7 500 Euro), 7 501 Euro: bis 50 000 Euro. Verfall des Abgeordneten: ohne Geldstrafe, auch ohne Vorsatz, außer die Spende ist richtig ausgewiesen. Personenkomitee ohne Registrierung mit 10 000 Euro: bis 30 000 Euro. -/
theorem verwaltungsstrafen_beispiele :
    strafe true .spendeNichtAusgewiesenBehaltenZerlegt = .strafe 2000000 .uebererlaubterBetrag ∧
    strafe false .spendeNichtAusgewiesenBehaltenZerlegt = .nichtStrafbar ∧
    strafe true (.unrichtigerBericht 4999900) = .nichtStrafbar ∧
    strafe true (.unrichtigerBericht 5000000) = .strafe 5000000 .keiner ∧
    strafe true (.spendeUmgeleitet 750000) = .nichtStrafbar ∧
    strafe true (.spendeUmgeleitet 750100) = .strafe 5000000 .keiner ∧
    strafe false (.verfallAbgeordneter false) = .strafe 0 .spendenbetrag ∧ strafe false (.verfallAbgeordneter true) = .nichtStrafbar ∧
    strafe false (.komiteeOhneRegistrierung 1000000) = .strafe 3000000 .keiner := by
  decide

end AustrianLawLean.PartG.Sanktionen
