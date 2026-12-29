import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Grundversorgungsgesetz: Zielgruppe, Ausschlüsse, Einschränkung, Rückerstattung, Rechtsberatung

Fassung: RIS, Gesetzesnummer 20000512, Dokumentnummer des Gesetzes LSB40029908, geltende Fassung am 28. Dezember 2026
(zuletzt geändert durch LGBl. Nr. 138/2026; der RIS-Kopf des Gesetzes (§ 0) nennt die Novelle 138/2026 noch nicht). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 4 Z 1 (LSB40032184):** „Fremde: Menschen, die nicht Staatsangehörige eines Mitgliedstaates der Europäischen Union, einer
  Vertragspartei des Europäischen Wirtschaftsraumes oder der Schweiz sind“.
* **§ 5 Abs 1 (LSB40032185), Eingang:** „Die Grundversorgung wird hilfs- und schutzbedürftigen Fremden, die ihren Aufenthalt und
  Hauptwohnsitz im Land Salzburg haben, gewährt. Trotz Aufenthalt und Hauptwohnsitz im Land Salzburg kommt eine solche nicht in
  Betracht für: 1. Fremde, die in einer Betreuungseinrichtung des Bundes untergebracht sind; 2. Fremde, die von der
  Koordinationsstelle […] einem anderen Bundesland zur Betreuung zugewiesen worden sind; 3. Fremde, die […] eigenmächtig verlassen
  haben; 4. Fremde, bei denen die Behörde Kenntnis darüber erlangt, dass a) sie kein Recht auf Verbleib im Bundesgebiet gemäß
  Art 10 Abs 3 der Verfahrensverordnung haben; […]“.
* **§ 5 Abs 2 (LSB40032185):** „Hilfsbedürftigkeit liegt jedenfalls nicht vor, wenn der Bund, andere Bundesländer oder sonstige
  Personen oder Einrichtungen auf Grund gesetzlicher, statutarischer oder vertraglicher Regelung zur Leistung der Grundversorgung
  oder einer dieser gleichartigen Versorgung verpflichtet sind oder zu leisten hätten.“
* **§ 5 Abs 3 Z 4 (LSB40032185), Auszug:** Fremde ohne Aufenthaltsrecht, die nicht abschiebbar sind, „wobei die Schutzbedürftigkeit
  entfällt, wenn diese aus Gründen, welche diese allein selbst zu vertreten haben, nicht an der Ausstellung des Heimreisezertifikates
  mitwirken“.
* **§ 5 Abs 3 Z 5 (LSB40032185):** „Fremde mit Zuerkennung der Flüchtlingseigenschaft nach Art 13 iVm Art 24 der Statusverordnung
  während der ersten vier Monate nach Zuerkennung, soweit sie keine Sozialunterstützungsleistungen nach dem Salzburger
  Sozialunterstützungsgesetz (SUG) in Anspruch nehmen“.
* **§ 5 Abs 3 Z 6 (LSB40032185), Auszug:** Personen, „die sich rechtmäßig im Inland aufhalten und ihren Hauptwohnsitz im Bundesland
  Salzburg haben, jedoch mangels einer fünfjährigen Aufenthaltsdauer gemäß § 4 Abs 2 Z 2 SUG noch nicht in die Zielgruppe der
  Sozialunterstützung fallen“.
* **§ 6 Abs 4 (LSB40032186):** „Ansprüche auf Leistungen der Grundversorgung können weder übertragen noch gepfändet oder verpfändet
  werden.“
* **§ 6 Abs 3 Z 1 (LSB40032186), Auszug:** Andere als die üblichen Leistungen können „in hinreichend begründeten Ausnahmefällen“
  für einen „angemessenen Zeitraum, der so kurz wie möglich sein sollte“, bereitgestellt werden.
* **§ 9 Abs 1 (LSB40032187), Eingang:** „Zuwendungen zur Deckung des täglichen Bedarfs (§ 4 Z 10) können eingestellt oder
  eingeschränkt werden, wenn die betreffende Person“ und dann 1. bis 9. (u. a. Z 4: einen Aufenthaltsort oder die Unterkunft „nicht
  in Anspruch nimmt oder ohne begründete Abmeldung unerlaubt verlässt“; Z 5: „einen Folgeantrag gemäß Art 3 Z 19 der
  Verfahrensverordnung eingereicht hat“).
* **§ 9 Abs 3 (LSB40032187):** Die Maßnahme ist verhältnismäßig zu treffen, „wobei in jedem Fall der Zugang zur medizinischen
  Versorgung und ein würdiger Lebensstandard zu gewährleisten sind.“ Der Maßnahme „hat eine Anhörung der betreffenden Person
  voranzugehen, soweit dies ohne Aufschub möglich ist.“
* **§ 9 Abs 4 (LSB40032187):** „Ändern sich die Umstände, auf denen die Entscheidung basierte, so ist auf Antrag der oder des
  Betroffenen eine erneute Prüfung verpflichtend durchzuführen“.
* **§ 10 (LSB40018607):** „Für die Dauer einer Anhaltung ruht die Grundversorgung. Sie endet mit Entfall der Voraussetzungen für
  die Gewährung nach § 5 oder durch Verzicht der Leistungsempfängerin oder des Leistungsempfängers.“
* **§ 11 Abs 3 (LSB40032188):** „Die Rückerstattung kann zur Gänze nachgesehen werden, wenn das Verschulden der oder des
  Verpflichteten geringfügig ist und die Folgen unbedeutend sind oder durch die Rückerstattung der Erfolg der Grundversorgung
  gefährdet wäre.“
* **§ 15 Z 1 (LSB40032191):** Im Verwaltungsweg ist zu entscheiden, wenn Leistungen nicht gewährt werden und die Person „binnen
  zwei Wochen ab Zugang der diesbezüglichen Entscheidung eine bescheidmäßige Feststellung verlangt“.
* **§ 15a Abs 2 (LSB40032192):** Eine unentgeltliche Rechtsberatung „kommt nicht in Betracht“ 1. „für Antragstellerinnen und Antragsteller, die über ausreichend eigene Mittel verfügen“; 2. in Verfahren, in denen „schriftlich dokumentiert“ ist, „dass die Erhebung einer Beschwerde keine konkrete Aussicht auf Erfolg hat.“
* **§ 20 Abs 1 (LSB40018614):** Verwaltungsübertretung mit einer Geldstrafe „bis zu 3.000 €“ für die Verweigerung der Auskunft oder
  das Erschleichen von Leistungen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in der Normsuche der RIS-Judikatur (VwGH, VfGH, LVwG) mit ‚GrundversorgungsG Slbg‘ und am 29. Dezember 2026 mit ‚GrundversorgungsG Slbg 2007‘: keine Treffer; eine Volltextsuche
nach dem Gesetzestitel nennt nur eine Entscheidung des LVwG zum Mindestsicherungsgesetz. Null Treffer heißen nur, dass das RIS
unter diesen Abfragen nichts verzeichnet.

## Geltungsbeginn

Die modellierten §§ 4, 5, 9, 11, 15 und 15a gelten in der Fassung LGBl. Nr. 138/2026 seit 23. Dezember 2026 (§ 24 Abs 12); vorher
`offen`. Die früheren Fassungen sind nicht verglichen. Nach § 24 Abs 12 lit a bis c sind vor dem 12. Juni 2026 eingeleitete Verfahren
und zuerkannte Status den neuen Gruppen gleichgestellt; nach lit d können Personen mit Recht nach § 54a AsylG oder § 46a Abs 3 und 4
NAG Leistungen rückwirkend ab 12. Juni 2026 erhalten (nicht modelliert).

## Befunde

* **Ein anderer zahlt (`verpflichtung_schliesst_aus`):** Dann liegt Hilfsbedürftigkeit „jedenfalls nicht“ vor (§ 5 Abs 2).
* **Heimreisezertifikat (`heimreise_selbst_verschuldet`):** Die Schutzbedürftigkeit nicht Abschiebbarer entfällt, wenn sie allein
  aus eigenen Gründen nicht mitwirken.
* **Flüchtlinge (`fluechtling_nur_ohne_sozialunterstuetzung`):** Vier Monate und nur ohne Sozialunterstützung.
* **Aufenthaltstitel mit Existenzmitteln:** In der Gruppe ohne fünfjährigen Aufenthalt nicht schutzbedürftig (§ 5 Abs 3 Z 6).
* **Frist (`bescheid_zwei_wochen`):** Zwei Wochen ab Zugang, nur für Antragsteller; ob § 33 Abs 2 AVG verschiebt, ist offen.

**Annahmen:** Tatsachen sind Eingaben, Wertungen ohne Voreinstellung; Monate vollendet (Lesart).

## Nicht modelliert

* Die Einstellung und Einschränkung nach § 9 Abs 1 und 2 (Befugnis, Gründe Z 1 bis 9) und die erneute Prüfung (Abs 4).
* Das Erlöschen nach § 10 (modelliert ist nur das Ruhen bei Anhaltung), Rückerstattungsfälle und Teilzahlungen (§ 11 Abs 1, 2, 4).
* Die Leistungen (§ 6), eigene Mittel und Kräfte (§§ 7, 8), §§ 12 bis 14, § 15 Z 2 und § 15a Abs 1.
* §§ 16 bis 22 (Auskunft, Datenschutz, Kosten, Abgaben, Strafen, Verweise).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Z 1, § 5 Abs 1 bis 3 Z 4 bis 6, § 9 Abs 3, § 10, § 11 Abs 3, § 15 Z 1, § 15a Abs 2 Salzburger GVG | `verpflichtung_schliesst_aus`, `heimreise_selbst_verschuldet`, `fluechtling_nur_ohne_sozialunterstuetzung`, `bescheid_zwei_wochen`

namespace AustrianLawLean.SbgGrvG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen Grundlagen.Fristende

/-- Schutzgruppe nach § 5 Abs 3 Salzburger GVG (Tatsachen; Ausnahmen je Gruppe als Eingaben). -/
inductive Schutz where
  /-- Z 1: Antragstellerinnen und Antragsteller. -/
  | antragsteller
  /-- Z 2: subsidiärer Schutz. -/
  | subsidiaer
  /-- Z 3: besonderer Schutz, Vertriebenen-Aufenthaltsrecht, Titel nach § 41a NAG oder § 54a AsylG. -/
  | besondererSchutz
  /-- Z 4: ohne Aufenthaltsrecht, nicht abschiebbar; `selbstVerhindert`: Es steht fest, dass die Person das Scheitern des
      Heimreisezertifikats allein selbst zu vertreten hat. -/
  | nichtAbschiebbar (selbstVerhindert : Bool)
  /-- Z 5: Flüchtlingseigenschaft, `monate` vollendete Monate nach Zuerkennung; `sozialunterstuetzung`: SUG-Bezug. -/
  | fluechtling (monate : Nat) (sozialunterstuetzung : Bool)
  /-- Z 6: rechtmäßiger Aufenthalt ohne die fünfjährige Aufenthaltsdauer nach SUG (Eingabe). `titelMitExistenzmitteln`: ein
      sonstiger Aufenthaltstitel, für dessen Zuerkennung ausreichende Existenzmittel erforderlich sind (dann nicht
      schutzbedürftig). -/
  | unterFuenfJahren (titelMitExistenzmitteln : Bool)
  /-- Z 7: aus der Ukraine vertriebene Drittstaatsangehörige mit gestatteter Durchreise. -/
  | ukraine
  /-- Keine der Gruppen. -/
  | keiner
  deriving DecidableEq, Repr

/-- Steht die Schutzbedürftigkeit aus den Tatsachen fest? Z 4 entfällt bei Selbstverhinderung; Z 5 nur ohne SUG-Bezug und in den
    ersten vier vollendeten Monaten. -/
def schutzFeststehend : Schutz → Bool
  | .keiner => false
  | .nichtAbschiebbar selbst => !selbst
  | .fluechtling monate su => !su && decide (monate < 4)
  | .unterFuenfJahren titel => !titel
  | _ => true

/-- Die Tatsachen und Wertungen eines Falls. Jedes Feld ist Pflicht; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 4 Z 1: kein Staatsangehöriger eines EU-, EWR-Staates oder der Schweiz. -/
  fremd : Bool
  /-- § 5 Abs 1: Aufenthalt und Hauptwohnsitz im Land Salzburg. -/
  salzburgWohnsitz : Bool
  /-- § 5 Abs 1 Z 1: in einer Betreuungseinrichtung des Bundes untergebracht. -/
  betreuungBund : Bool
  /-- § 5 Abs 1 Z 2: einem anderen Bundesland zugewiesen. -/
  zugewiesenAnders : Bool
  /-- § 5 Abs 1 Z 3: eigenmächtig verlassen, ohne Einvernehmen. -/
  eigenmaechtigVerlassen : Bool
  /-- § 5 Abs 1 Z 4: Die Behörde hat Kenntnis von einem Umstand der Buchstaben a bis d. -/
  kenntnisKeinRecht : Bool
  /-- § 5 Abs 2: der Bund, ein anderes Land oder eine andere Stelle ist zur Leistung verpflichtet oder hätte sie zu leisten. -/
  verpflichtetAnderer : Bool
  /-- § 5 Abs 2: hilfsbedürftig (Wertung). -/
  hilfsbeduerftig : Wertung
  /-- § 5 Abs 3: Schutzgruppe. -/
  schutz : Schutz
  /-- § 5 Abs 3 Z 5 („soweit“): Die Sozialunterstützung deckt nur einen Teil des Bedarfs. -/
  nurTeilbezug : Bool
  /-- § 10: Anhaltung; die Grundversorgung ruht. -/
  angehalten : Bool

/-- § 5 Abs 1 bis 2: Ausschlüsse und Verpflichtung eines anderen aus den Tatsachen. -/
def ausschlussFeststeht (f : Fall) : Bool :=
  f.betreuungBund || f.zugewiesenAnders || f.eigenmaechtigVerlassen || f.kenntnisKeinRecht

/-- §§ 4, 5, 9, 11, 15 und 15a in der Fassung LGBl. Nr. 138/2026 gelten seit 23. Dezember 2026 (§ 24 Abs 12). Nach dessen lit a
    bis c sind Antragsteller mit Verfahren vor dem 12. Juni 2026 und vorher zuerkannte Asyl- und subsidiär Schutzberechtigte den
    Gruppen des § 5 Abs 3 gleichgestellt (Eingabe der passenden Gruppe). -/
def stand138 : Datum := ⟨2026, 12, 23⟩

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- § 5 Abs 1 bis 3: Anspruch auf Grundversorgung. Feststehende Ausschlüsse, eine Verpflichtung eines anderen, fehlender Wohnsitz,
    fehlende Schutzgruppe oder fehlende Fremdeneigenschaft ergeben `nein`; sonst entscheidet die Hilfsbedürftigkeit. `nein` gibt es
    auch für die Dauer einer Anhaltung: Dann ruht die Grundversorgung nur, sie endet nicht (§ 10). -/
def anspruch (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand138 then offen
  else if !f.fremd || !f.salzburgWohnsitz || ausschlussFeststeht f || f.verpflichtetAnderer || f.angehalten then nein
  else match f.schutz with
    -- „soweit“: Bei Teilbezug lässt der Text offen, ob der Schutz ganz oder nur zum Teil entfällt.
    | .fluechtling monate true =>
      if f.nurTeilbezug && decide (monate < 4) then und offen f.hilfsbeduerftig else nein
    | s => if schutzFeststehend s then f.hilfsbeduerftig else nein

/-- **Satz (Verpflichtung eines anderen):** Ist ein anderer zur Leistung verpflichtet, liegt Hilfsbedürftigkeit „jedenfalls
    nicht“ vor; der Anspruch ist `nein`. -/
theorem verpflichtung_schliesst_aus (stichtag : Datum) (ht : Datum.lt stichtag stand138 = false) (f : Fall)
    (h : f.verpflichtetAnderer = true) : anspruch stichtag f = nein := by
  simp [anspruch, ht, h]

/-- **Satz (Heimreise selbst verschuldet):** Wer allein selbst verhindert, dass das Heimreisezertifikat ausgestellt wird, ist nicht
    mehr schutzbedürftig (§ 5 Abs 3 Z 4). -/
theorem heimreise_selbst_verschuldet : schutzFeststehend (.nichtAbschiebbar true) = false := by
  decide

/-- **Satz (Flüchtlinge nur ohne Sozialunterstützung):** Wer in den ersten vier Monaten nach Zuerkennung der Flüchtlingseigenschaft
    SUG bezieht, ist in der Gruppe Z 5 nicht schutzbedürftig; ohne SUG-Bezug ist er es. -/
theorem fluechtling_nur_ohne_sozialunterstuetzung (m : Nat) (h : m < 4) :
    schutzFeststehend (.fluechtling m true) = false ∧ schutzFeststehend (.fluechtling m false) = true := by
  simp [schutzFeststehend, h]

/-- Beispiel: Ein Antragsteller mit Wohnsitz in Salzburg, ohne Ausschluss, hilfsbedürftig: Anspruch steht zu. -/
def beispielAntragsteller : Fall :=
  { fremd := true, salzburgWohnsitz := true, betreuungBund := false, zugewiesenAnders := false,
    eigenmaechtigVerlassen := false, kenntnisKeinRecht := false, verpflichtetAnderer := false,
    hilfsbeduerftig := ja, schutz := .antragsteller, nurTeilbezug := false, angehalten := false }

example : anspruch heute beispielAntragsteller = ja := by decide
example : anspruch ⟨2026, 12, 22⟩ beispielAntragsteller = offen ∧ anspruch ⟨2026, 12, 23⟩ beispielAntragsteller = ja := by decide
example : anspruch heute { beispielAntragsteller with kenntnisKeinRecht := true } = nein := by decide
example : anspruch heute { beispielAntragsteller with schutz := .nichtAbschiebbar true } = nein := by decide
example : anspruch heute { beispielAntragsteller with schutz := .fluechtling 3 true } = nein := by decide
example : anspruch heute { beispielAntragsteller with schutz := .fluechtling 3 false } = ja := by decide
example : anspruch heute { beispielAntragsteller with schutz := .fluechtling 4 false } = nein := by decide
example : anspruch heute { beispielAntragsteller with schutz := .unterFuenfJahren false } = ja ∧
    anspruch heute { beispielAntragsteller with schutz := .unterFuenfJahren true } = nein := by decide
example : anspruch heute { beispielAntragsteller with angehalten := true } = nein ∧
    anspruch heute { beispielAntragsteller with schutz := .fluechtling 1 true } = nein ∧
    anspruch heute { beispielAntragsteller with schutz := .fluechtling 1 true, nurTeilbezug := true } = offen := by decide

/-- § 15a Abs 2: Unentgeltliche Rechtsberatung kommt nicht in Betracht bei ausreichenden Mitteln oder bei schriftlich
    dokumentierter fehlender konkreter Aussicht. `ja` heißt: ausgeschlossen. -/
def beratungAusgeschlossen (stichtag : Datum) (ausreichendeMittel : Bool) (keineAussicht : Wertung) : Wertung :=
  if Datum.lt stichtag stand138 then offen else oder (ofBool ausreichendeMittel) keineAussicht

example : beratungAusgeschlossen heute true offen = ja := by decide
example : beratungAusgeschlossen heute false ja = ja := by decide
example : beratungAusgeschlossen heute false offen = offen := by decide
example : beratungAusgeschlossen ⟨2026, 12, 22⟩ true ja = offen := by decide

/-- § 9 Abs 3 letzter Satz: Geladen und nicht erschienen ist ein Fall, in dem die Anhörung „insbesondere nicht möglich“ ist.
    `ja`: nicht möglich. Für andere Fälle sagt der Satz nichts (`offen`). -/
def anhoerungNichtMoeglich (stichtag : Datum) (geladen erschienen : Bool) : Wertung :=
  if Datum.lt stichtag stand138 then offen else if geladen && !erschienen then ja else offen

example : anhoerungNichtMoeglich heute true false = ja ∧ anhoerungNichtMoeglich heute true true = offen := by decide

/-- § 15 Z 1: Eine Antragstellerin oder ein Antragsteller verlangt die bescheidmäßige Feststellung über nicht gewährte
    Leistungen (§ 4 Z 10 oder 11) binnen zwei Wochen ab Zugang der Entscheidung. `ja` bis zum vierzehnten Tag, `nein` nach dem
    nächsten Werktag, dazwischen `offen`; vor `stand138` offen. -/
def bescheidVerlangenRechtzeitig (zugang verlangt : Datum) : Wertung :=
  if Datum.lt zugang stand138 then offen else rechtzeitigMitOderOhneVerschiebung (zugang.plusTage 14) verlangt

/-- **Satz (Bescheid zwei Wochen):** Zugang am 11. Jänner 2027: am 25. Jänner rechtzeitig, am 26. nicht. -/
theorem bescheid_zwei_wochen : bescheidVerlangenRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = ja ∧
    bescheidVerlangenRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = nein ∧
    bescheidVerlangenRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ = offen := by
  decide

/-- § 11 Abs 3: Die Rückerstattung kann zur Gänze nachgesehen werden, wenn das Verschulden geringfügig und die Folgen
    unbedeutend sind, oder wenn durch die Rückerstattung der Erfolg der Grundversorgung gefährdet wäre (Befugnis). -/
def nachsichtMoeglich (stichtag : Datum) (verschuldenGeringfuegig folgenUnbedeutend erfolgGefaehrdet : Bool) : Wertung :=
  if Datum.lt stichtag stand138 then offen else ofBool ((verschuldenGeringfuegig && folgenUnbedeutend) || erfolgGefaehrdet)

example : nachsichtMoeglich heute true true false = ja ∧ nachsichtMoeglich heute true false false = nein ∧
    nachsichtMoeglich heute false false true = ja ∧ nachsichtMoeglich ⟨2026, 12, 22⟩ true true true = offen := by
  decide

end AustrianLawLean.SbgGrvG.Gesetz
