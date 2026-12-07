import AustrianLawLean.VersStG.Gegenstand

/-!
# Versicherungssteuer: Steuerberechnung und Steuersätze (§ 5 VersStG 1953)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. VersStG 1953 § 5 (`NOR40268816`, bis 31. Dezember 2027; ab 1. Jänner 2028 `NOR40280863`, nur mit einem zusätzlichen Satz in Abs 6 über den Einmalerlag). Gesetzesnummer 10003834.
Geld in Cent, Sätze in Basispunkten (10 000 sind 100 Prozent).

Zitate:
* **§ 5 Abs 1 VersStG:** „Die Steuer wird für jede einzelne Versicherung berechnet. Die Bemessungsgrundlage ist 1. regelmäßig das Versicherungsentgelt; 2. bei Pflanzenversicherungen gegen Elementarschäden (Hagel, Frost und andere ungünstige Witterungsverhältnisse) in der Land- und Forstwirtschaft, einschließlich der Einrichtungen, die dem Schutz dieser Kulturen dienen, und bei Versicherungen von landwirtschaftlichen Nutztieren gegen Krankheiten, Seuchen und Unfälle für jedes Versicherungsjahr die Versicherungssumme.“
* **§ 5 Abs 2 VersStG:** „Bei Versicherungen, für die die Steuer vom Versicherungsentgelt und nach dem gleichen Steuersatz zu berechnen ist, darf der Versicherer die Steuer vom Gesamtbetrag der an ihn gezahlten Versicherungsentgelte berechnen, wenn er die Steuer in das Versicherungsentgelt eingerechnet hat.“
* **§ 5 Abs 5 Z 1 VersStG** (Lebensversicherung): „1. bei der Lebens- und Invaliditätsversicherung (Kapital- und Rentenversicherungen aller Art) und bei ähnlichen Versicherungen: a) 11 v. H. des Versicherungsentgeltes für Kapitalversicherungen einschließlich fondsgebundener Lebensversicherungen auf den Er- oder den Er- und Ablebensfall, mit einer Höchstlaufzeit – von weniger als zehn Jahren ab Vertragsabschluss, wenn der Versicherungsnehmer und die versicherten Personen im Zeitpunkt des Abschlusses des Versicherungsvertrages jeweils das 50. Lebensjahr vollendet haben, beziehungsweise – von weniger als fünfzehn Jahren ab Vertragsabschluss in allen anderen Fällen, wenn keine laufende, im Wesentlichen gleichbleibende Prämienzahlung vereinbart ist. Ist der Versicherungsnehmer keine natürliche Person, gilt das Erfordernis der Vollendung des 50. Lebensjahres nur für die versicherten Personen. b) 4 vH des Versicherungsentgeltes in allen übrigen Fällen,“
* **§ 5 Abs 5 Z 2 bis 4 VersStG:** „2. bei der Alters-, Hinterbliebenen- und Invaliditätsversorgung im Sinne des Pensionskassengesetzes und bei ausländischen Einrichtungen im Sinne des § 5 Z 4 des Pensionskassengesetzes, bei der betrieblichen Kollektivversicherung im Sinne des § 93 des Versicherungsaufsichtsgesetzes 2016 (VAG 2016), BGBl. I Nr. 34/2015, sowie bei der Pensionszusatzversicherung im Sinne des § 108b des Einkommensteuergesetzes 1988 2,5 vH der Beiträge, 3. bei der Krankenversicherung 1 v. H. des Versicherungsentgeltes, 4. bei den anderen Versicherungen mit Ausnahme der im Abs. 2 bezeichneten Versicherungen 11 vH des Versicherungsentgeltes,“
* **§ 5 Abs 5 Z 5 VersStG** (Überweisung an Pensionskassen): „5. bei der Überweisung des Deckungserfordernisses gemäß § 48 des Pensionskassengesetzes oder § 96 VAG 2016 oder bei Leistung von Übertragungsbeträgen an ausländische Einrichtungen im Sinne des § 5 Z 4 des Pensionskassengesetzes – 2,5 vH des Deckungserfordernisses oder Übertragungsbetrages, wenn die Leistungszusage (§ 1 BPG) allen oder bestimmten Gruppen von bei diesen Unternehmen Beschäftigten gewährt wurde.“ Und: „– 4 vH des Deckungserfordernisses oder Übertragungsbetrages, wenn die Leistungszusage (§ 1 BPG) nicht allen oder bestimmten Gruppen von Beschäftigten eines Unternehmens gewährt wurde.“
* **§ 5 Abs 6 Satz 1 VersStG:** „Bei Lebensversicherungen unterliegt das gezahlte Versicherungsentgelt nachträglich einer weiteren Steuer von 7 v. H., wenn 1. das Versicherungsverhältnis in welcher Weise immer in eine in Abs. 5 Z 1 lit. a bezeichnete Versicherung verändert wird;“
* **§ 5 Abs 7 VersStG:** „Bei Pflanzenversicherungen gegen Elementarschäden (Hagel, Frost und andere ungünstige Witterungsverhältnisse) in der Land- und Forstwirtschaft, einschließlich der Einrichtungen, die dem Schutz dieser Kulturen dienen, und bei Versicherungen von landwirtschaftlichen Nutztieren gegen Krankheiten, Seuchen und Unfälle beträgt die Steuer für jedes Versicherungsjahr 0,2 ‰ der Versicherungssumme.“
* **§ 5 Abs 6 VersStG, Fassung ab 1. Jänner 2028** (`NOR40280863`), letzter Satz: „Der Einmalerlag gemäß § 4 Abs. 1 Z 12 ist für Zwecke dieser Bestimmung nicht zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtssatz und Rechtsprechung

Abgefragt: `ris.py judikatur "VersStG 1953 §5"` (1 Treffer, VwGH 97/17/0311, siehe `VersStG.Gegenstand`) und `"VersStG 1953 §6"` (11 Treffer, zu § 6 in der Fassung vor der Neunummerierung; die Sätze und die Absatzzählung des Gesetzes haben sich verschoben).
* **VwGH Ro 2017/16/0016, 12. 9. 2017 (RS 1 bis 3, `ECLI:AT:VWGH:2017:RO2017160016.J01` bis `.J03`; zitiert als § 6 Abs 1a Z 2 in der damaligen Fassung, inhaltlich der heutige § 5 Abs 6 Z 2 (Zuordnung vom Modell angenommen)):** Eine „laufende, im Wesentlichen gleichbleibende Prämienzahlung“ liegt vor, wenn während der gesamten Versicherungsdauer die Prämien mindestens einmal jährlich zu zahlen sind und sich der Jahresprämienbetrag nicht wesentlich ändert; eine Prämienfreistellung von mehr als einem Jahr nimmt dem Vertrag diese Eigenschaft; maßgebend ist der Zeitpunkt des auslösenden Rückkaufs. Das Modell: die Eingabe `laufendePraemie` (Wahrheitswert) ist so zu belegen.
* **VwGH 2002/17/0200, 18. 12. 2002 (RS 1) zur Krankenversicherung:** Der Begriff wird im VersStG nicht definiert; die Definitionen des VersVG sind nicht abschließend. Die Frage, ob eine Versicherung Krankenversicherung ist, ist Eingabe (`Versicherung.kranken`).

## Befunde

* **Die Steuersätze des § 5 Abs 5 sind 11, 4, 2,5, 1 und 11 Prozent, nach der Art der Versicherung (`satz_lebens_lit_a`, `satz_lebens_lit_b`, `satz_pension`, `satz_kranken`, `satz_andere`),** die Hagel-, Frost- und Nutztierversicherung zahlt 0,2 Promille der Versicherungssumme je Versicherungsjahr (`satz_pflanzen_nutztiere`). Eine Feuerversicherung mit eigenem Satz kennt § 5 nicht; sie ist eine „andere Versicherung“ mit 11 Prozent, die Feuerschutzsteuer steht in einem anderen Gesetz (`VersStG.Gegenstand.feuerschutz_nicht_im_entgelt`).
* **Kapitalversicherungen mit kurzer Laufzeit zahlen 11 Prozent, sonst 4 Prozent (`lebens_kurz_11`):** bei einer Höchstlaufzeit unter zehn Jahren (alle 50 oder älter) oder unter fünfzehn Jahren (sonst), wenn keine laufende gleichbleibende Prämie vereinbart ist. Die Grenze liegt bei zehn Jahren minus einem Tag: Genau zehn Jahre sind nicht „weniger als zehn“.
* **Die nachträgliche Steuer von 7 Prozent gleicht den Unterschied zwischen 4 und 11 Prozent aus (`nachsteuer_gleicht_aus`):** Wer einen 4-Prozent-Vertrag so ändert, dass er unter lit a fällt, zahlt insgesamt dasselbe wie bei Abschluss als lit a, bis auf höchstens einen Cent Rundung.
* **Die motorbezogene Versicherungssteuer wird zur Steuer des § 5 dazugezählt, ihre Bemessungsgrundlage ist nicht das Entgelt (`kfz_gesamt_getrennt`):** Die Kraftfahrzeug-Haftpflichtprämie trägt 11 Prozent, dazu kommt die motorbezogene Steuer.

**Annahmen und Lesarten:** (1) § 5 Abs 5 Z 1 lit a: das „wenn keine laufende, im Wesentlichen gleichbleibende Prämienzahlung vereinbart ist“ steht hinter dem zweiten Teilstrich. Das Modell liest es als Bedingung für **beide** Teilstriche (Lesart `beide`, Hauptlesart); die Gegenlesart bezieht es nur auf den zweiten (Lesart `nurZweiter`): Dann zahlt ein Vertrag mit Personen ab 50 und weniger als zehn Jahren 11 Prozent auch bei laufender Prämie. Der Unterschied betrifft nur diesen Fall (`lesart_unterschied`). Rechtsprechung zu dieser Frage wurde nicht gefunden. (2) Rundung: Das Gesetz sagt nichts zur Rundung der Steuer je Versicherung; das Modell rundet kaufmännisch auf Cent (Basispunkte), `steuerCent`; bei Berechnung vom Gesamtbetrag nach § 5 Abs 2 wird die Summe gerundet (`summe_rundet_einmal`). (3) Z 2 nimmt als Bemessung „Beiträge“ (die Beiträge sind das Entgelt, die Pensionskassenbeiträge zählen nach § 3 Abs 1 zum Entgelt). (4) Die Nachsteuer nach Abs 6 Z 2 (Rückkauf, Kapitalabfindung) ist nur als Eingabe `nachsteuerPflichtig` abgebildet, die Zeiträume (zehn bzw. fünfzehn Jahre, Aufstockung auf das Zweifache) nicht. (5) Die Höchstlaufzeit von `lebensKapital` ist in vollen Jahren angegeben (abgerundet): 9 heißt „weniger als zehn Jahre“, 10 nicht mehr. (6) Z 5: der Satz „Die Mitglieder von Vertretungsorganen juristischer Personen stellen allein jedenfalls keine bestimmte Gruppe von Beschäftigten dar“ ist nicht abgebildet; ob die Zusage einer Gruppe gewährt wurde (`uebertragungGruppe` gegen `uebertragungEinzel`), ist Eingabe.

**Definitionssätze (ausgewiesen):** `satz_lebens_lit_a`, `satz_lebens_lit_b`, `satz_pension`, `satz_kranken`, `satz_andere`, `satz_pflanzen_nutztiere`, `lebens_kurz_11`, `lesart_unterschied`, `kfz_gesamt_getrennt` und `summe_rundet_einmal` entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

## Nicht modelliert

* Abs 3 (Gesamtversicherungssumme mit Gestattung), Abs 4 (Pauschverfahren), Abs 8 (Mitwirkungspflicht), Abs 9 (Fremdwährung), die Ermittlung der „laufenden Prämienzahlung“ im Einzelfall (Zeitpunkte, Prämienherabsetzung über 50 Prozent), die Aufstockung auf mehr als das Zweifache (Abs 6 letzter Absatz); die Fassung ab 2028 nur als Einmalerlag-Hinweis (`VersStG.Gegenstand.einmalerlag_ab_2028`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VersStG.Steuersatz

/-- Die Lesarten von § 5 Abs 5 Z 1 lit a (Annahme 1). -/
inductive Lesart where
  /-- Die Bedingung der laufenden Prämie gilt für beide Teilstriche (Hauptlesart). -/
  | beide
  /-- Die Bedingung gilt nur für den zweiten Teilstrich. -/
  | nurZweiter
  deriving DecidableEq, Repr

/-- Die Arten der Versicherung nach § 5 Abs 5 und 7 (jeweils mit den Tatsachen, die entscheiden). Keine Vorgaben. -/
inductive Versicherung where
  /-- Z 1: Kapitalversicherung auf den Er- oder Er- und Ablebensfall: Höchstlaufzeit in vollen Jahren (abgerundet), ob VN und alle versicherten Personen bei Abschluss das 50. Lebensjahr vollendet haben (bei VN ohne natürliche Person: nur die versicherten), ob eine laufende gleichbleibende Prämie vereinbart ist. -/
  | lebensKapital (hoechstlaufzeitJahre : Nat) (alleAb50 : Bool) (laufendePraemie : Bool)
  /-- Z 1 für andere Lebens- und Invaliditätsversicherungen (Rentenversicherungen, ähnliche): lit b mit 4 Prozent. -/
  | lebensSonst
  /-- Z 2: Pensionskassen, betriebliche Kollektivversicherung, Pensionszusatzversicherung. -/
  | pension
  /-- Z 3: Krankenversicherung. -/
  | kranken
  /-- Z 4: alle anderen (Haftpflicht, Kasko, Feuer, Hausrat, Unfall und so weiter). -/
  | andere
  /-- Z 5 erster Teilstrich: Überweisung des Deckungserfordernisses oder Übertragungsbetrag, Zusage allen oder Gruppen. -/
  | uebertragungGruppe
  /-- Z 5 zweiter Teilstrich: Zusage nicht allen oder Gruppen. -/
  | uebertragungEinzel
  /-- Abs 7: Pflanzenversicherung gegen Elementarschäden und Nutztierversicherung: Versicherungssumme als Bemessungsgrundlage. -/
  | pflanzenOderNutztiere
  deriving DecidableEq, Repr

/-- Lit a: 11 Prozent, wenn Höchstlaufzeit und Bedingungen zutreffen (Lesart 1 oder 2). -/
def lebensLitA (l : Lesart) (hoechstlaufzeit : Nat) (alleAb50 laufendePraemie : Bool) : Bool :=
  match l with
  | .beide =>
      !laufendePraemie && decide (hoechstlaufzeit < (if alleAb50 then 10 else 15))
  | .nurZweiter =>
      (alleAb50 && decide (hoechstlaufzeit < 10)) || (!alleAb50 && !laufendePraemie && decide (hoechstlaufzeit < 15))

/-- Der Steuersatz in Basispunkten (10 000 sind 100 Prozent; Abs 7 mit 2 Basispunkten gleich 0,2 Promille). -/
def Versicherung.satzBp (l : Lesart) : Versicherung → Nat
  | .lebensKapital z a p => if lebensLitA l z a p then 1100 else 400
  | .lebensSonst => 400
  | .pension => 250
  | .kranken => 100
  | .andere => 1100
  | .uebertragungGruppe => 250
  | .uebertragungEinzel => 400
  | .pflanzenOderNutztiere => 2

/-- Die Bemessungsgrundlage ist beim Satz nach Abs 7 die Versicherungssumme, sonst das Versicherungsentgelt (oder Deckungserfordernis), jeweils in Cent: Die Eingabe `betrag` ist die richtige Größe. Steuer in Cent, kaufmännisch gerundet. -/
def steuerCent (betragCent satzBp : Nat) : Nat := (betragCent * satzBp + 5000) / 10000

/-- Die Steuer der Versicherung `v` vom Betrag (Entgelt, Deckungserfordernis oder Versicherungssumme) in Cent. -/
def Versicherung.steuer (l : Lesart) (v : Versicherung) (betragCent : Nat) : Nat := steuerCent betragCent (v.satzBp l)

/-- § 5 Abs 6: die nachträgliche Steuer von 7 Prozent auf das gezahlte Entgelt, wenn eine Veränderung nach Z 1 oder Z 2 eintritt. -/
def nachsteuerCent (entgeltCent : Nat) (nachsteuerPflichtig : Bool) : Nat :=
  if nachsteuerPflichtig then steuerCent entgeltCent 700 else 0

/-- § 5 Abs 2: die Steuer vom Gesamtbetrag mehrerer Entgelte zum gleichen Satz (die Summe wird einmal gerundet). -/
def steuerAufSumme (entgelteCent : List Nat) (satzBp : Nat) : Nat := steuerCent entgelteCent.sum satzBp

/-- § 5 und § 6 VersStG: Kraftfahrzeug-Haftpflicht: Steuer des § 5 (11 Prozent des Entgelts) plus motorbezogene Steuer (in Cent). -/
def kfzGesamt (entgeltCent motorbezogenCent : Nat) : Nat := steuerCent entgeltCent 1100 + motorbezogenCent

/-! ## Sätze -/

/-- Befund: Lebensversicherung, Kapitalversicherung mit kurzer Laufzeit und ohne laufende Prämie: 11 Prozent. -/
theorem satz_lebens_lit_a (l : Lesart) :
    (Versicherung.lebensKapital 9 true false).satzBp l = 1100 ∧ (Versicherung.lebensKapital 14 false false).satzBp l = 1100 := by
  cases l <;> decide

/-- Befund: Sonstige Lebensversicherung (Rentenversicherung, lange Kapitalversicherung): 4 Prozent. -/
theorem satz_lebens_lit_b (l : Lesart) :
    Versicherung.lebensSonst.satzBp l = 400 ∧ (Versicherung.lebensKapital 15 false false).satzBp l = 400 ∧
    (Versicherung.lebensKapital 10 true false).satzBp l = 400 := by
  cases l <;> decide

/-- Befund: Pension 2,5 Prozent, Übertragungen 2,5 und 4 Prozent. -/
theorem satz_pension (l : Lesart) :
    Versicherung.pension.satzBp l = 250 ∧ Versicherung.uebertragungGruppe.satzBp l = 250 ∧
    Versicherung.uebertragungEinzel.satzBp l = 400 := by
  cases l <;> decide

/-- Befund: Krankenversicherung 1 Prozent. -/
theorem satz_kranken (l : Lesart) : Versicherung.kranken.satzBp l = 100 := by
  cases l <;> decide

/-- Befund: Alle anderen Versicherungen 11 Prozent. -/
theorem satz_andere (l : Lesart) : Versicherung.andere.satzBp l = 1100 := by
  cases l <;> decide

/-- Befund: Pflanzen- und Nutztierversicherung: 0,2 Promille der Versicherungssumme: bei 100 000 Euro Versicherungssumme 20 Euro. -/
theorem satz_pflanzen_nutztiere (l : Lesart) :
    Versicherung.pflanzenOderNutztiere.steuer l 10000000 = 2000 := by
  cases l <;> decide

/-- Befund: Laufzeitgrenzen: für Personen ab 50 weniger als zehn Jahre, sonst weniger als fünfzehn; genau die Grenze zählt nicht. -/
theorem lebens_kurz_11 :
    (Versicherung.lebensKapital 9 true false).satzBp .beide = 1100 ∧ (Versicherung.lebensKapital 10 true false).satzBp .beide = 400 ∧
    (Versicherung.lebensKapital 14 false false).satzBp .beide = 1100 ∧ (Versicherung.lebensKapital 15 false false).satzBp .beide = 400 := by
  decide

/-- Befund: Nur im Fall ‚alle ab 50, unter zehn Jahre, laufende Prämie‘ unterscheiden sich die Lesarten (11 Prozent gegen 4 Prozent). -/
theorem lesart_unterschied :
    (Versicherung.lebensKapital 9 true true).satzBp .nurZweiter = 1100 ∧ (Versicherung.lebensKapital 9 true true).satzBp .beide = 400 := by
  decide

/-- Befund: Die Lesarten stimmen sonst überein (alle anderen Eingaben). -/
theorem lesart_sonst_gleich (z : Nat) (a p : Bool) (h : ¬ (a = true ∧ p = true ∧ z < 10)) :
    lebensLitA .beide z a p = lebensLitA .nurZweiter z a p := by
  cases a <;> cases p <;> simp [lebensLitA] at h ⊢ <;> omega

/-- Befund: Die Nachsteuer von 7 Prozent bringt einen 4-Prozent-Vertrag auf die 11 Prozent des Falles lit a: 4 plus 7 sind 11 Prozent; durch die Rundung beider Posten kann der Gesamtbetrag um höchstens einen Cent vom Betrag bei Abschluss nach lit a abweichen. -/
theorem nachsteuer_gleicht_aus (e : Nat) :
    steuerCent e 1100 ≤ steuerCent e 400 + nachsteuerCent e true + 1 ∧
    steuerCent e 400 + nachsteuerCent e true ≤ steuerCent e 1100 + 1 := by
  simp only [steuerCent, nachsteuerCent, ite_true]
  omega

/-- Befund: Rundung des Gesamtbetrags: Gerundet wird die Summe einmal; zwei Entgelte von je 0,04 Euro (4 Cent) zu 11 Prozent: Summe 8 Cent mal 11 Prozent gleich 0,88 Cent gleich 1 Cent; einzeln 0,44 Cent gleich 0 Cent. -/
theorem summe_rundet_einmal :
    steuerAufSumme [4, 4] 1100 = 1 ∧ steuerCent 4 1100 + steuerCent 4 1100 = 0 := by
  decide

/-- Befund: Die Kraftfahrzeug-Haftpflicht zahlt 11 Prozent vom Entgelt plus die motorbezogene Versicherungssteuer unabhängig davon. Beispiel: Entgelt 500 Euro, motorbezogene 35,25 Euro: 55 Euro plus 35,25 Euro. -/
theorem kfz_gesamt_getrennt : kfzGesamt 50000 3525 = 5500 + 3525 ∧ kfzGesamt 0 3525 = 3525 := by
  decide

/-- Beispiele: 1 000 Euro Entgelt: andere 110 Euro, Kranken 10 Euro, Pension 25 Euro, lit b 40 Euro; Nachsteuer 70 Euro; keine Nachsteuer 0. -/
example :
    Versicherung.andere.steuer .beide 100000 = 11000 ∧ Versicherung.kranken.steuer .beide 100000 = 1000 ∧
    Versicherung.pension.steuer .beide 100000 = 2500 ∧ Versicherung.lebensSonst.steuer .beide 100000 = 4000 ∧
    nachsteuerCent 100000 true = 7000 ∧ nachsteuerCent 100000 false = 0 := by
  decide

/-- Befund: Rundung höchstens ein halber Cent: Das gerundete Ergebnis mal 10 000 liegt höchstens 5 000 über und 4 999 unter dem genauen Wert. -/
theorem steuer_rundung (betrag satz : Nat) :
    steuerCent betrag satz * 10000 ≤ betrag * satz + 5000 ∧ betrag * satz ≤ steuerCent betrag satz * 10000 + 4999 := by
  unfold steuerCent
  omega

end AustrianLawLean.VersStG.Steuersatz
