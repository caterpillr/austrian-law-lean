import AustrianLawLean.Grundlagen.Datum

/-!
# Rezeptpflicht: Gültigkeit des Rezepts, Wiederholung, Apothekenvorbehalt, Strafe (§§ 1, 4, 6, 7 Rezeptpflichtgesetz)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Rezeptpflichtgesetz (RezeptPG, Gesetzesnummer 10010351): § 1 (`NOR40264004`), § 4 (`NOR40258992`),
§ 6 (`NOR40256732`), § 7 (`NOR40256734`). Eine Abfrage der Paragraphenliste mit Fassungsdatum 1. Juni 2028 liefert dieselben Dokumentnummern; eine kundgemachte
künftige Fassung gibt es nicht. Das Gesetz gehört thematisch zum Arzneimittelgesetz und liegt deshalb im Verzeichnis `AMG`. Die Rezeptgebühr regelt § 136 ASVG
(`ASVG.Rezeptgebuehr`); hier wird nur darauf verwiesen.

Zitate:
* **§ 1 Abs 5 RezeptPG:** „Arzneimittel und Tierarzneimittel, die der Verschreibungspflicht unterliegen, dürfen, sofern es sich nicht um die Abgabe durch Hersteller,
  Depositeure oder Arzneimittelgroßhändler (§§ 57 und 58 des Arzneimittelgesetzes sowie §§ 43 und 44 des Bundesgesetzes über Tierarzneimittel
  (Tierarzneimittelgesetz – TAMG), BGBl. I Nr. 186/2023) handelt, nur in Apotheken zur Abgabe bereitgehalten, angeboten oder abgegeben werden.“
* **§ 4 Abs 1 RezeptPG:** „Ein Rezept für Arzneimittel verliert zwölf Monate nach seinem Ausstellungsdatum seine Gültigkeit, sofern nicht der Verschreibende einen
  kürzeren Gültigkeitszeitraum auf dem Rezept vermerkt hat, oder die erste Abgabe nicht spätestens einen Monat nach dem auf dem Rezept angegebenen Ausstellungsdatum
  erfolgt.“
* **§ 4 Abs 2 RezeptPG:** „Sofern vom Verschreibenden auf dem Rezept für Arzneimittel nichts anderes vermerkt ist, darf die Abgabe fünfmal wiederholt werden. Die
  wiederholte Abgabe ist verboten, wenn das Arzneimittel auf Grund der gemäß § 1 erlassenen Verordnungen einer solchen Abgabebeschränkung (Wiederholungsverbot)
  unterworfen ist und der Verschreibende auf dem Rezept nicht ausdrücklich die wiederholte Abgabe angeordnet hat.“
* **§ 4 Abs 4 RezeptPG:** „Die Abgabe eines rezeptpflichtigen Arzneimittels auf Grund eines Rezeptes, das nicht den Vorschriften des § 3 entspricht oder dessen
  Gültigkeit abgelaufen ist, ist verboten.“
* **§ 4 Abs 6 RezeptPG:** „Der Apotheker ist berechtigt, in besonderen Notfällen Arzneimittel auch ohne Vorliegen eines Rezeptes abzugeben; jedoch nur in der kleinsten im
  Handel erhältlichen Packung.“
* **§ 6 Abs 1 RezeptPG:** „Wer 1. ein verschreibungspflichtiges Arzneimittel oder Tierarzneimittel in einer Apotheke entgegen § 1 Abs. 1, 2 oder 2a abgibt oder 2. ein
  Arzneimittel oder Tierarzneimittel entgegen § 1 Abs. 5 zur Abgabe bereithält, anbietet oder abgibt oder 3. zum Zwecke eines unbefugten Arzneimittel- oder
  Tierarzneimittelbezuges ein Rezept fälscht oder verfälscht, oder 4. mit einem gefälschten oder verfälschten Rezept in einer Apotheke ein Arzneimittel oder
  Tierarzneimittel bezieht oder dies versucht, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet,
  eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 3 600 Euro zu bestrafen.“
* **§ 6 Abs 2 und 3 RezeptPG:** „Arzneimittel oder Tierarzneimittel, die entgegen § 6 Abs. 1 Z 2 zur Abgabe bereitgehalten, angeboten oder abgegeben werden, sowie ein aus der
  Abgabe erzielter Erlös, unterliegen dem Verfall.“ „Wer ein rezeptpflichtiges Arzneimittel oder Tierarzneimittel außerhalb einer Apotheke erwirbt, ist nicht wegen Anstiftung
  oder Beihilfe zu einer Übertretung nach Abs. 1 Z 2 strafbar; es kann jedoch auf den Verfall des Arzneimittels oder Tierarzneimittels selbständig erkannt werden.“
* **§ 7 RezeptPG:** „Dieses Bundesgesetz findet auf Arzneimittel oder Tierarzneimittel, die ein Suchtgift im Sinne des Suchtmittelgesetzes, BGBl. I Nr. 112/1997, in der jeweils
  geltenden Fassung enthalten, keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "RezeptPG §4"` bei VwGH (0 Treffer) und beim OGH (Justiz, 0 Treffer, 9. Dezember 2026). Eine Rechtsprechung zur Berechnung der Gültigkeit des Rezepts wurde nicht
gefunden.

## Annahmen (Lesart)

* **Fristende:** Das Gesetz ordnet keine Fristenregel an. Das Modell nimmt als letzten Tag der Gültigkeit den Jahrestag des Ausstellungsdatums (`Grundlagen.Datum.plusJahre`, fehlt der Tag,
  der letzte Tag des Monats; § 902 Abs 2 ABGB sinngemäß) und als letzten Tag für die erste Abgabe den Monatstag (`plusMonate`); ohne Verschiebung bei einem freien Tag, weil es keine
  Verfahrensfrist ist. Das ist eine Lesart ohne Rechtsprechung.
* **Kürzere Gültigkeit:** Wie der Verschreibende „einen kürzeren Gültigkeitszeitraum“ vermerkt, sagt das Gesetz nicht; das Modell nimmt den letzten Gültigkeitstag als Datum (`kuerzerBis`).
* **Wiederholung:** „darf die Abgabe fünfmal wiederholt werden“ heißt eine Erstabgabe und fünf Wiederholungen, zusammen höchstens sechs Abgaben (`wiederholung_hoechstens_fuenf`); das ist die
  nächstliegende Lesart des Wortlauts, eine Entscheidung dazu wurde nicht gefunden.
* **Formgerecht:** Ob das Rezept die Angaben des § 3 RezeptPG enthält (Name und Berufssitz des Verschreibenden, Patient, Arzneimittel, Darreichungsform, Menge und Stärke, Ausstellungsdatum, Unterschrift
  oder Signatur), ist Parameter; die Nachtragsrechte des Apothekers nach § 3 Abs 2 und 3 sind nicht modelliert (der Aufrufer prüft nach dem Nachtrag).

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; das gilt für alle Sätze dieses Moduls außer den Beispielen.

* **Formmangel und Ablauf schließen die Abgabe aus (`ohne_form_nie_zulaessig`, `abgelaufen_nie_zulaessig`):** Ein Rezept, das nicht formgerecht oder abgelaufen ist, berechtigt nie zur Abgabe; maßgeblich für den Ablauf ist der
  Tag der Abgabe, nicht der Tag der ersten Abgabe.
* **Höchstens sechs Abgaben (`wiederholung_hoechstens_fuenf`):** Ohne anderen Vermerk des Verschreibenden gibt es nach der Erstabgabe höchstens fünf Wiederholungen.
* **Die Erstabgabe hat ein kürzeres Fenster (`erste_abgabe_nach_einem_monat_verspaetet`):** Wer das Rezept erst nach einem Monat erstmals einlöst, kann es nicht mehr einlösen, obwohl es zwölf Monate gültig wäre.
* **Strafrahmen (`strafe_hoechstens`):** Höchststrafe 3 600 Euro, für alle vier Tatbestände; das Gesetz kennt keinen höheren Rahmen für Wiederholung.

## Nicht modelliert

* Die Vermerke auf dem Rezept bei jeder Abgabe (§ 4 Abs 3), der Inhalt des Rezepts im Einzelnen (§ 3, `NOR40258991`), die Einstufung der Arzneimittel als rezeptpflichtig (Verordnung nach § 1 Abs 1; Bescheid nach § 2 Abs 1), Rezepte für Tiere, grenzüberschreitende Rezepte (§ 3a, § 4 Abs 5),
  elektronische Rezepte im Einzelnen, Dopingverbot (§§ 2a, 6a), Abgabe an Hebammen und Viehschneider (§ 1 Abs 2, 2a), Verschreibungsrechte der Gesundheitsberufe (§ 1 Abs 1a, 1b), Suchtgift (§ 7: das Gesetz ist dann nicht anwendbar;
  geregelt ist es im Suchtmittelrecht, `SMG.Suchtgift`), Rezeptgebühr (`ASVG.Rezeptgebuehr`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AMG.Rezeptpflicht

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 4: Gültigkeit und Wiederholung -/

/-- Das Rezept, soweit es für Gültigkeit und Wiederholung zählt. -/
structure Rezept where
  /-- Ausstellungsdatum auf dem Rezept. -/
  ausstellung : Datum
  /-- Vom Verschreibenden vermerkter kürzerer Gültigkeitszeitraum, als letzter Gültigkeitstag (§ 4 Abs 1; die Darstellung ist Lesart). -/
  kuerzerBis : Option Datum := none
  /-- Vom Verschreibenden vermerkte andere Zahl der Wiederholungen (§ 4 Abs 2 Satz 1); `none`: nichts vermerkt, fünf Wiederholungen. -/
  wiederholungen : Option Nat := none
  /-- Der Verschreibende hat die wiederholte Abgabe ausdrücklich angeordnet (§ 4 Abs 2 Satz 2). -/
  wiederholungAngeordnet : Bool := false
  /-- Das Rezept entspricht den Vorschriften des § 3 (Parameter, siehe Dateikopf). -/
  formgerecht : Bool := true

/-- Letzter Tag der Gültigkeit: zwölf Monate nach dem Ausstellungsdatum, bei vermerkter kürzerer Gültigkeit der frühere Tag (§ 4 Abs 1). -/
def gueltigBis (r : Rezept) : Datum :=
  let regel := Datum.plusJahre r.ausstellung 1
  match r.kuerzerBis with
  | none => regel
  | some k => if Datum.le k regel then k else regel

/-- Letzter Tag für die erste Abgabe: einen Monat nach dem Ausstellungsdatum (§ 4 Abs 1). -/
def ersteAbgabeBis (r : Rezept) : Datum := Datum.plusMonate r.ausstellung 1

/-- Zahl der Wiederholungen, die das Rezept zulässt (§ 4 Abs 2 Satz 1): fünf, sofern nichts anderes vermerkt ist. -/
def zulaessigeWiederholungen (r : Rezept) : Nat := r.wiederholungen.getD 5

/-- Ergebnis der Prüfung, ob ein Rezept eine Abgabe trägt. Jedes Verbot hat seinen Grund. -/
inductive Abgabe where
  /-- Die Abgabe ist nach § 4 zulässig. -/
  | zulaessig
  /-- Das Rezept entspricht nicht den Vorschriften des § 3 (§ 4 Abs 4). -/
  | verbotenFormmangel
  /-- Die Gültigkeit ist abgelaufen (§ 4 Abs 1 und 4). -/
  | verbotenAbgelaufen
  /-- Die erste Abgabe erfolgt später als einen Monat nach dem Ausstellungsdatum (§ 4 Abs 1). -/
  | verbotenErsteAbgabeZuSpaet
  /-- Die wiederholte Abgabe ist durch Verordnung beschränkt (Wiederholungsverbot) und nicht ausdrücklich angeordnet (§ 4 Abs 2 Satz 2). -/
  | verbotenWiederholungsverbot
  /-- Die zulässige Zahl der Wiederholungen ist ausgeschöpft (§ 4 Abs 2 Satz 1). -/
  | verbotenWiederholungenErschoepft
  deriving DecidableEq, Repr

/-- § 4 Abs 1, 2 und 4: Darf auf das Rezept am Tag `heute` abgegeben werden? `bisherigeAbgaben` ist die Zahl der Abgaben, die auf das Rezept schon erfolgt sind (0: die erste Abgabe).
    `wiederholungsverbot`: Das Arzneimittel unterliegt nach einer Verordnung nach § 1 dem Wiederholungsverbot. -/
def pruefeAbgabe (r : Rezept) (heute : Datum) (bisherigeAbgaben : Nat) (wiederholungsverbot : Bool) : Abgabe :=
  if !r.formgerecht then .verbotenFormmangel
  else if !Datum.le heute (gueltigBis r) then .verbotenAbgelaufen
  else if bisherigeAbgaben = 0 then
    if Datum.le heute (ersteAbgabeBis r) then .zulaessig else .verbotenErsteAbgabeZuSpaet
  else if wiederholungsverbot && !r.wiederholungAngeordnet then .verbotenWiederholungsverbot
  else if bisherigeAbgaben ≤ zulaessigeWiederholungen r then .zulaessig
  else .verbotenWiederholungenErschoepft

/-- Befund: Ein Rezept, das den Vorschriften des § 3 nicht entspricht, trägt keine Abgabe. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_form_nie_zulaessig (r : Rezept) (h : r.formgerecht = false) (heute : Datum) (n : Nat) (v : Bool) :
    pruefeAbgabe r heute n v ≠ .zulaessig := by
  simp [pruefeAbgabe, h]

/-- Befund: Ein Rezept, dessen Gültigkeit am Tag der Abgabe abgelaufen ist, trägt keine Abgabe. (ausgewiesen: entfaltet die Definition) -/
theorem abgelaufen_nie_zulaessig (r : Rezept) (heute : Datum) (h : Datum.le heute (gueltigBis r) = false) (n : Nat) (v : Bool) :
    pruefeAbgabe r heute n v ≠ .zulaessig := by
  unfold pruefeAbgabe
  cases hf : r.formgerecht <;> simp [h]

/-- Befund: Ohne anderen Vermerk gibt es nach der Erstabgabe höchstens fünf Wiederholungen: Hat das Rezept schon sechs Abgaben getragen (die erste und fünf Wiederholungen), ist
    die nächste verboten (soweit nicht schon ein anderer Grund greift). (ausgewiesen: entfaltet die Definition) -/
theorem wiederholung_hoechstens_fuenf (r : Rezept) (hw : r.wiederholungen = none) (heute : Datum) (v : Bool) :
    pruefeAbgabe r heute 6 v ≠ .zulaessig := by
  unfold pruefeAbgabe zulaessigeWiederholungen
  simp [hw]
  split <;> try simp
  split <;> try simp
  split <;> simp

/-- Beispiele: Ein Rezept vom 4. Jänner 2027 (Ausstellungsdatum). Erste Abgabe am 4. Februar 2027 (letzter Tag der Monatsfrist) zulässig, am 5. Februar zu spät; gültig bis 4. Jänner 2028;
    fünfte Wiederholung zulässig, die sechste verboten; mit vermerkter kürzerer Gültigkeit bis 31. Jänner 2027 am 1. Februar abgelaufen; bei einem Wiederholungsverbot ist die Wiederholung ohne
    ausdrückliche Anordnung verboten, mit Anordnung zulässig; ohne Formgerechtigkeit verboten. -/
theorem abgabe_beispiele :
    gueltigBis ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ = ⟨2028, 1, 4⟩ ∧
    ersteAbgabeBis ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ = ⟨2027, 2, 4⟩ ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2027, 2, 4⟩ 0 false = .zulaessig ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2027, 2, 5⟩ 0 false = .verbotenErsteAbgabeZuSpaet ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2027, 11, 1⟩ 5 false = .zulaessig ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2027, 12, 1⟩ 6 false = .verbotenWiederholungenErschoepft ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2028, 1, 5⟩ 2 false = .verbotenAbgelaufen ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, some ⟨2027, 1, 31⟩, none, false, true⟩ ⟨2027, 2, 1⟩ 1 false = .verbotenAbgelaufen ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2027, 3, 1⟩ 1 true = .verbotenWiederholungsverbot ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, true, true⟩ ⟨2027, 3, 1⟩ 1 true = .zulaessig ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, (some 2), false, true⟩ ⟨2027, 3, 1⟩ 3 false = .verbotenWiederholungenErschoepft ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, false⟩ ⟨2027, 1, 5⟩ 0 false = .verbotenFormmangel := by
  decide

/-- Befund: Die erste Abgabe hat das kürzere Fenster: Wer das Rezept erstmals nach einem Monat einlösen will, kann es nicht mehr, auch wenn es zwölf Monate gültig wäre
    (Gültigkeit am 20. Februar 2027 noch gegeben, die Erstabgabe aber verspätet). -/
theorem erste_abgabe_nach_einem_monat_verspaetet :
    Datum.le ⟨2027, 2, 20⟩ (gueltigBis ⟨⟨2027, 1, 4⟩, none, none, false, true⟩) = true ∧
    pruefeAbgabe ⟨⟨2027, 1, 4⟩, none, none, false, true⟩ ⟨2027, 2, 20⟩ 0 false = .verbotenErsteAbgabeZuSpaet := by
  decide

/-- Notfallabgabe ohne Rezept (§ 4 Abs 6). -/
inductive Notfallabgabe where
  /-- Der Apotheker gibt in einem besonderen Notfall die kleinste im Handel erhältliche Packung ab. -/
  | zulaessigKleinstePackung
  /-- Eine größere Packung ist auch im Notfall nicht ohne Rezept abzugeben. -/
  | verbotenGroessere
  deriving DecidableEq, Repr

/-- § 4 Abs 6: Ob ein „besonderer Notfall“ vorliegt, ist ein unbestimmter Rechtsbegriff und Voraussetzung; hier wird nur die Packungsgröße geprüft. -/
def notfall (kleinstePackung : Bool) : Notfallabgabe :=
  if kleinstePackung then .zulaessigKleinstePackung else .verbotenGroessere

/-! ## § 1 Abs 5: Apothekenvorbehalt -/

/-- Wer ein Arzneimittel bereithält, anbietet oder abgibt. -/
inductive Anbieter where
  /-- Eine öffentliche Apotheke oder eine Anstaltsapotheke. -/
  | apotheke
  /-- Eine ärztliche oder tierärztliche Hausapotheke: § 28 Abs 1 ApoG gestattet Ärzten die Abgabe; ob sie „Apotheke“ im Sinn des § 1 Abs 5 ist, sagt das Gesetz nicht, das Modell entscheidet es nicht. -/
  | hausapotheke
  /-- Hersteller, Depositeur oder Arzneimittelgroßhändler (§§ 57 und 58 AMG). -/
  | herstellerDepositeurGrosshaendler
  /-- Jeder andere, etwa eine Drogerie, ein Supermarkt oder eine Privatperson (keine Hausapotheke). -/
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis zum Apothekenvorbehalt der rezeptpflichtigen Arzneimittel. -/
inductive Vorbehalt where
  /-- § 1 Abs 5 schließt das Bereithalten, Anbieten und Abgeben nicht aus (an wen Hersteller, Depositeure und Großhändler abgeben dürfen, regelt § 57 AMG, `AMG.Abgabe.belieferung`). -/
  | zulaessig
  /-- Eine Hausapotheke: ob § 1 Abs 5 sie ausschließt, ist nicht entschieden (nicht „verboten“, nicht „zulässig“). -/
  | hausapothekeNichtGeprueft
  /-- Verboten: nur Apotheken (§ 1 Abs 5); Verwaltungsübertretung nach § 6 Abs 1 Z 2, Verfall nach Abs 2. -/
  | nurApotheken
  /-- Das Gesetz ist nicht anwendbar, weil das Arzneimittel ein Suchtgift enthält (§ 7); das Suchtmittelrecht gilt. -/
  | gesetzNichtAnwendbar
  deriving DecidableEq, Repr

/-- § 1 Abs 5 und § 7: Darf ein rezeptpflichtiges Arzneimittel von diesem Anbieter bereitgehalten, angeboten oder abgegeben werden? `enthaeltSuchtgift`: das Arzneimittel enthält ein Suchtgift. -/
def apothekenvorbehalt (a : Anbieter) (enthaeltSuchtgift : Bool) : Vorbehalt :=
  if enthaeltSuchtgift then .gesetzNichtAnwendbar
  else match a with
    | .apotheke => .zulaessig
    | .hausapotheke => .hausapothekeNichtGeprueft
    | .herstellerDepositeurGrosshaendler => .zulaessig
    | .andere => .nurApotheken

/-- Beispiele: Alle Ausgänge. -/
theorem vorbehalt_beispiele :
    apothekenvorbehalt .apotheke false = .zulaessig ∧
    apothekenvorbehalt .herstellerDepositeurGrosshaendler false = .zulaessig ∧
    apothekenvorbehalt .andere false = .nurApotheken ∧
    apothekenvorbehalt .andere true = .gesetzNichtAnwendbar ∧
    apothekenvorbehalt .hausapotheke false = .hausapothekeNichtGeprueft := by
  decide

/-! ## § 6: Verwaltungsstrafe -/

/-- Die Tatbestände des § 6 Abs 1 Z 1 bis 4. -/
inductive Tat where
  /-- Z 1: Abgabe in einer Apotheke entgegen § 1 Abs 1, 2 oder 2a. -/
  | abgabeInApothekeEntgegen
  /-- Z 2: Bereithalten, Anbieten oder Abgeben entgegen § 1 Abs 5 (außerhalb einer Apotheke). -/
  | bereithaltenAusserhalbApotheke
  /-- Z 3: Fälschen oder Verfälschen eines Rezepts zum Zweck unbefugten Bezugs. -/
  | rezeptFaelschen
  /-- Z 4: Bezug (auch Versuch) mit einem gefälschten Rezept in einer Apotheke. -/
  | mitGefaelschtemRezept
  deriving DecidableEq, Repr

/-- Höchste Geldstrafe in Cent (§ 6 Abs 1: bis zu 3 600 Euro), für jeden Tatbestand; kein höherer Rahmen für Wiederholung. -/
def hoechststrafeCent (_ : Tat) : Nat := 360000

/-- Verfall nach § 6 Abs 2: Unterliegt das Arzneimittel samt Erlös dem Verfall? Nur beim Tatbestand der Z 2. -/
def verfall (t : Tat) : Bool := decide (t = .bereithaltenAusserhalbApotheke)

/-- § 6 Abs 3: Wer außerhalb einer Apotheke erwirbt, ist nicht wegen Anstiftung oder Beihilfe zu Z 2 strafbar (der Verfall kann dennoch selbständig ausgesprochen werden). -/
def erwerberStrafbarNachZ2 : Bool := false

/-- Befund: Die Höchststrafe beträgt für jeden Tatbestand 3 600 Euro. (ausgewiesen: entfaltet die Definition) -/
theorem strafe_hoechstens (t : Tat) : hoechststrafeCent t = 360000 := rfl

/-- Beispiele: Verfall nur bei Z 2; der Erwerber außerhalb der Apotheke ist nicht strafbar. -/
theorem strafe_beispiele :
    verfall .bereithaltenAusserhalbApotheke = true ∧ verfall .rezeptFaelschen = false ∧
    verfall .abgabeInApothekeEntgegen = false ∧ erwerberStrafbarNachZ2 = false := by
  decide

end AustrianLawLean.AMG.Rezeptpflicht
