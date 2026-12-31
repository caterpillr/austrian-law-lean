import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Landes-Gleichbehandlungsgesetz 2023: Kommission (§§ 37, 39), Antrag und Vorschläge (§ 40), Beauftragte (§ 43), Kontaktpersonen (§ 47), Ruhen und Enden (§ 50)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001756). Quellen (RIS, Landesnormen, CC BY 4.0): § 37 (LST40030750, seit
1. 6. 2023), § 39 (LST40036350, seit 22. 7. 2026), § 40 (LST40036351, seit 22. 7. 2026), § 43 (LST40036353, seit 22. 7. 2026), § 47
(LST40030760, seit 1. 6. 2023), § 50 (LST40036355, seit 22. 7. 2026).

## Anwendungsbereich

Der 2. und der 4. Teil gelten für Bedienstete und Bewerberinnen und Bewerber zum Land, zu einer Gemeinde oder einem Gemeindeverband
(§ 2 Abs 1). Für Lehrerinnen und Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen
gelten nur die §§ 41, 46 und 49 (§ 2 Abs 3); für sie sagen die Funktionen dieses Moduls nichts. Ob jemand darunter fällt, wird
vorausgesetzt und nicht geprüft.

## Geltungsbeginn

Das Gesetz gilt seit 1. 6. 2023 (`geltungsbeginn`); für frühere Tage geben `befugnisseAm` und `bestellfehlerAm` `none` und
`ruhtWegenAbwesenheit` `offen`. §§ 37 und 47 sind seither
unverändert. Mit 22. 7. 2026 (LGBl. Nr. 70/2026, `novelle`) sind geändert: § 39 nur in Abs 5 (Geschäftsstelle, nicht gerechnet); § 40
Abs 9 (früher ‚hat‘ die Kommission Vorschlag und Aufforderung zu übermitteln, heute hat sie das Recht); § 43 Abs 1 (früher war die
Kommission vor der Bestellung nicht anzuhören); § 50 Abs 1 (früher ruhte die Funktion auch während eines Disziplinarverfahrens und
einer Suspendierung). § 58a Abs 2 nennt außerdem § 40 Abs 1, 2 und 11 (Verweise auf die §§ 5 bis 15 neu gefasst) und § 50 Abs 3
Z 2; die Funktionen geben für diese Stellen nur die heutige Fassung wieder. `befugnisseAm` und `bestellfehlerAm` geben für Tage vor der Novelle `none`. `ruhtWegenAbwesenheit` betrifft die
Abwesenheit, die in beiden Fassungen gleich geregelt ist.

## Lesarten und Annahmen

* **Ruhen bei Abwesenheit (§ 50 Abs 1 Z 2 lit c).** Die Funktion ruht ‚während der Zeit … einer Abwesenheit vom Dienst von länger als
  drei Monaten‘. Ob das die ganze Zeit einer so langen Abwesenheit meint oder nur die Zeit nach Ablauf der drei Monate, lässt der Text
  offen: In den ersten drei Monaten einer längeren Abwesenheit ist das Ergebnis offen, danach steht das Ruhen fest.
* **Vorsitz (§ 39 Abs 1).** Der Text behält den ‚Vorsitz‘ einem verwaltungsrichterlichen Mitglied vor; über die Stellvertretung sagt er
  nichts.
* **Sieben Tage (§ 39 Abs 2).** Gezählt wird der Abstand zwischen dem Tag der Einberufung und dem Sitzungstag. Was eine verspätete
  Einberufung für den Beschluss bedeutet, sagt der Text nicht. Fällt der späteste Tag auf einen freien Tag, ist zwischen diesem Tag
  und dem Werktag davor offen, ob die Einberufung rechtzeitig ist.
* **Monatszählung beim Ruhen.** Die drei Monate laufen ab dem ersten Tag der Abwesenheit bis zum gleich bezifferten Tag des dritten
  Folgemonats (`Datum.plusMonate`, am Monatsende der letzte Tag des Monats).
* **Kontaktpersonen in kleinen Gemeinden.** § 47 Abs 1 Z 7 ordnet Kontaktpersonen ‚für‘ Gemeinden und Gemeindeverbände an, Abs 4 die
  Bestellung ab fünfzehn Bediensteten. Für kleinere Gemeinden ist die Antwort offen; wer in einem Gemeindeverband bestellt, ist nicht
  geregelt.

## Befunde

* **Die Kommission ist eine Dreierbank ohne Enthaltung: Stimmengleichheit kann nicht entstehen.** § 39 Abs 7 verlangt alle Mitglieder
  und verbietet die Enthaltung; mit drei Stimmen gibt es immer eine Mehrheit (`angenommen_genau_ab_zwei`, `abgelehnt_genau_ab_zwei`).
* **Ein Mitglied kann allein eine Sitzung erzwingen** (§ 39 Abs 2 Satz 2).

## Rechtsprechung

Am 31. 12. 2026 im RIS abgefragt: Verwaltungsgerichtshof und Verfassungsgerichtshof mit dem Titel des Gesetzes und ‚StLGBG‘ (keine
Treffer), dazu ‚L-GBG‘ (Verwaltungsgerichtshof vier Treffer, davon zum steirischen Vorgängergesetz der Beschluss 2009/12/0147,
siehe `StmkLGlBG/Foerderung.lean`; Verfassungsgerichtshof keiner). Justiz und Landesverwaltungsgerichte sind mit dem Titel des
Gesetzes abgefragt (keine Treffer, siehe `StmkLGlBG/Fristen.lean`). Zu den Bestimmungen dieses Moduls ist keine Entscheidung
gefunden.

## Nicht modelliert

* § 39 Abs 3 bis 6 (beratende Stimme, Geschäftsordnung, Geschäftsstelle, Fachleute).
* Das Ermittlungsverfahren der Kommission (§ 42) und die Aufgaben nach §§ 38 und 48, darunter die Pflicht zur Übermittlung von
  Begutachtungsentwürfen (§ 38 Z 2).
* §§ 35, 36 (Unabhängigkeit, Verschwiegenheit) und § 43 Abs 2 Satz 1 (Erfahrung als Bedachtnahme): Wertungen ohne Rechtsfolge.
-/

-- Modultabelle: §§ 37, 39 Abs 1, 2 und 7, 40 Abs 2 bis 4 und 9, 43 Abs 1 bis 3, 47 Abs 2 bis 6, 50 Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 | `angenommen_genau_ab_zwei`, `beschluss`, `einberufungRechtzeitig`, `ruhtWegenAbwesenheit`, `kontaktpersonPflicht`

namespace AustrianLawLean.StmkLGlBG.Organe

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten des Gesetzes. -/
def geltungsbeginn : Datum := ⟨2023, 6, 1⟩

/-- Inkrafttreten der Änderungen durch LGBl. Nr. 70/2026 (§ 58a Abs 2). -/
def novelle : Datum := ⟨2026, 7, 22⟩

/-! ## Zusammensetzung der Kommission (§ 37) -/

/-- Woher ein Mitglied kommt (§ 37 Abs 2). -/
inductive Herkunft where
  /-- Verwaltungsrichterin oder Verwaltungsrichter des Landesverwaltungsgerichts. -/
  | verwaltungsgericht
  /-- Landesbedienstete oder Landesbediensteter des psychologisch-therapeutischen Dienstes. -/
  | psychologischerDienst
  /-- Eine andere Herkunft. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Mitglied oder Ersatzmitglied. -/
structure Mitglied where
  /-- Ist es eine Frau? -/
  frau : Bool
  /-- Herkunft nach § 37 Abs 2. -/
  herkunft : Herkunft

/-- Ein Mangel der Zusammensetzung. -/
inductive Mangel where
  /-- Die Zahl der Mitglieder ist nicht drei (Abs 1 und 3). -/
  | anzahl
  /-- Keine Frau (Abs 1 bzw. 3). -/
  | keineFrau
  /-- Nicht zwei aus dem Verwaltungsgericht (Abs 2). -/
  | richter
  /-- Nicht eines aus dem psychologisch-therapeutischen Dienst (Abs 2). -/
  | dienst
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 2; für Ersatzmitglieder gilt Abs 3 mit denselben Vorgaben.
@key 20001756/p37@LST40030750/abs1
@key 20001756/p37@LST40030750/abs2
@key 20001756/p37@LST40030750/abs3 -/
def maengel (m : List Mitglied) : List Mangel :=
  (if m.length = 3 then [] else [.anzahl]) ++
  (if m.any (·.frau) then [] else [.keineFrau]) ++
  (if (m.filter (·.herkunft == .verwaltungsgericht)).length = 2 then [] else [.richter]) ++
  (if (m.filter (·.herkunft == .psychologischerDienst)).length = 1 then [] else [.dienst])

/-- Eine zulässige Besetzung. -/
def musterKommission : List Mitglied := [⟨true, .verwaltungsgericht⟩, ⟨false, .verwaltungsgericht⟩, ⟨false, .psychologischerDienst⟩]

example : maengel musterKommission = [] := by decide
example : maengel [⟨false, .verwaltungsgericht⟩, ⟨false, .verwaltungsgericht⟩, ⟨false, .psychologischerDienst⟩] = [.keineFrau] := by decide
example : maengel [⟨true, .verwaltungsgericht⟩, ⟨true, .andere⟩, ⟨true, .psychologischerDienst⟩] = [.richter] := by decide
example : maengel [⟨true, .verwaltungsgericht⟩, ⟨true, .verwaltungsgericht⟩] = [.anzahl, .dienst] := by decide
example : maengel [] = [.anzahl, .keineFrau, .richter, .dienst] := by decide

/-- Die Dauer einer Bestellung in Jahren (§ 37 Abs 4, § 43 Abs 1 und 3, § 47 Abs 2 bis 4). -/
def funktionsJahre : Nat := 5

/-- § 37 Abs 4 und 5: Die Bestellung braucht die Zustimmung; eine Ergänzung während der Periode läuft nur bis zum Ende der Periode.
@key 20001756/p37@LST40030750/abs4
@key 20001756/p37@LST40030750/abs5 -/
def endeDerBestellung (periodenBeginn bestellt : Datum) (zustimmung : Bool) : Option Datum :=
  if zustimmung && Datum.le geltungsbeginn periodenBeginn && Datum.le periodenBeginn bestellt
      && Datum.lt bestellt (periodenBeginn.plusJahre funktionsJahre) then some (periodenBeginn.plusJahre funktionsJahre) else none

example : endeDerBestellung ⟨2028, 6, 1⟩ ⟨2028, 6, 1⟩ true = some ⟨2033, 6, 1⟩ := by decide +kernel
example : endeDerBestellung ⟨2028, 6, 1⟩ ⟨2030, 3, 1⟩ true = some ⟨2033, 6, 1⟩ := by decide +kernel
example : endeDerBestellung ⟨2028, 6, 1⟩ ⟨2030, 3, 1⟩ false = none := by decide +kernel
example : endeDerBestellung ⟨2028, 6, 1⟩ ⟨2033, 6, 1⟩ true = none := by decide +kernel
example : endeDerBestellung ⟨2023, 5, 31⟩ ⟨2024, 1, 1⟩ true = none := by decide +kernel

/-! ## Geschäftsführung (§ 39) -/

/-- § 39 Abs 1: Den Vorsitz kann nur ein verwaltungsrichterliches Mitglied führen.
@key 20001756/p39@LST40036350/abs1 -/
def vorsitzZulaessig (m : Mitglied) : Bool := m.herkunft == .verwaltungsgericht

example : vorsitzZulaessig ⟨true, .verwaltungsgericht⟩ = true ∧ vorsitzZulaessig ⟨true, .psychologischerDienst⟩ = false := by decide

/-- § 39 Abs 2 Satz 1 und 2: Einzuberufen ist bei Bedarf und immer, wenn mindestens ein Mitglied es verlangt.
@key 20001756/p39@LST40036350/abs2/satz1
@key 20001756/p39@LST40036350/abs2/satz2 -/
def einberufungPflicht (bedarf : Wertung) (verlangende : Nat) : Wertung :=
  if 1 ≤ verlangende then .ja else bedarf

example : einberufungPflicht .nein 1 = .ja := by decide
example : einberufungPflicht .nein 0 = .nein := by decide
example : einberufungPflicht .offen 0 = .offen := by decide

/-- § 39 Abs 2 Satz 3: mindestens sieben Tage vor dem Sitzungstermin, mit Tagesordnung. Fällt der späteste Tag auf einen freien Tag,
ist bis zum Werktag davor `ja`, danach bis zum rechnerischen Tag `offen`.
@key 20001756/p39@LST40036350/abs2/satz3 -/
def einberufungRechtzeitig (einberufen sitzung : Datum) (tagesordnung : Bool) : Option Wertung :=
  if Datum.lt einberufen geltungsbeginn || Datum.lt sitzung geltungsbeginn then none
  else if !tagesordnung then some .nein
  else some ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (sitzung.toTag - 7)).rechtzeitig einberufen.toTag)

example : einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ true = some .ja := by decide +kernel
example : einberufungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ true = some .nein := by decide +kernel
example : einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ false = some .nein := by decide +kernel
example : einberufungRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 14⟩ true = some .ja := by decide +kernel
example : einberufungRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 3, 14⟩ true = some .offen := by decide +kernel
example : einberufungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 14⟩ true = some .nein := by decide +kernel
example : einberufungRechtzeitig ⟨2023, 5, 1⟩ ⟨2023, 6, 8⟩ true = none := by decide +kernel

/-- Ausgang einer Abstimmung der Kommission. -/
inductive Beschluss where
  /-- Mit Mehrheit angenommen. -/
  | angenommen
  /-- Mit Mehrheit abgelehnt. -/
  | abgelehnt
  /-- Nicht alle drei Mitglieder sind anwesend. -/
  | nichtBeschlussfaehig
  /-- Die Stimmen ergeben nicht die Zahl der Anwesenden: Enthaltung oder unmögliche Eingabe. -/
  | stimmabgabeUnzulaessig
  deriving DecidableEq, Repr

/-- § 39 Abs 7: Anwesenheit aller drei Mitglieder, Stimmenmehrheit, keine Enthaltung. Die beratende Stimme der oder des
Beauftragten (Abs 3) zählt nicht.
@key 20001756/p39@LST40036350/abs7/satz1
@key 20001756/p39@LST40036350/abs7/satz2 -/
def beschluss (anwesend ja nein : Nat) : Beschluss :=
  if anwesend ≠ 3 then .nichtBeschlussfaehig
  else if ja + nein ≠ anwesend then .stimmabgabeUnzulaessig
  else if nein < ja then .angenommen else .abgelehnt

example : beschluss 3 2 1 = .angenommen := by decide
example : beschluss 3 1 2 = .abgelehnt := by decide
example : beschluss 2 2 0 = .nichtBeschlussfaehig := by decide
example : beschluss 3 2 0 = .stimmabgabeUnzulaessig := by decide
example : beschluss 3 3 1 = .stimmabgabeUnzulaessig := by decide

/-- **Satz:** Bei voller, gültiger Stimmabgabe wird genau dann angenommen, wenn mindestens zwei Ja-Stimmen abgegeben werden. -/
theorem angenommen_genau_ab_zwei (ja nein : Nat) (h : ja + nein = 3) : beschluss 3 ja nein = .angenommen ↔ 2 ≤ ja := by
  unfold beschluss
  by_cases hj : nein < ja
  · simp [h, hj]; omega
  · simp [h, hj]; omega

example : beschluss 3 2 1 = .angenommen ↔ 2 ≤ 2 := angenommen_genau_ab_zwei 2 1 rfl

/-- **Satz:** Bei voller, gültiger Stimmabgabe wird genau dann abgelehnt, wenn mindestens zwei Nein-Stimmen abgegeben werden. -/
theorem abgelehnt_genau_ab_zwei (ja nein : Nat) (h : ja + nein = 3) : beschluss 3 ja nein = .abgelehnt ↔ 2 ≤ nein := by
  unfold beschluss
  by_cases hj : nein < ja
  · simp [h, hj]; omega
  · simp [h, hj]; omega

example : beschluss 3 1 2 = .abgelehnt ↔ 2 ≤ 2 := abgelehnt_genau_ab_zwei 1 2 rfl

/-! ## Antrag an die Kommission und Folgen der Feststellung (§ 40) -/

/-- Wer einen Antrag stellt (§ 40 Abs 2). -/
inductive Antragsteller where
  /-- Bewerberin oder Bewerber um Aufnahme in ein Dienst- oder Ausbildungsverhältnis (Z 1). -/
  | bewerber
  /-- Bedienstete oder Bediensteter, die oder der eine ihr oder ihm zugefügte Verletzung des Gleichbehandlungsgebotes nach den §§ 5, 8,
  9, 10, 11 und 12 oder eine Verletzung des Gleichstellungsgebotes nach § 13 und § 14 behauptet (Z 2, Fassung seit 22. 7. 2026). -/
  | bediensteter (behauptet : Bool)
  /-- Gleichbehandlungsbeauftragte oder -beauftragter (Z 3). -/
  | beauftragter
  /-- Jemand anderer. -/
  | sonst

/-- § 40 Abs 2: Antragsberechtigung.
@key 20001756/p40@LST40036351/abs2 -/
def antragsberechtigt : Antragsteller → Bool
  | .bewerber => true
  | .bediensteter b => b
  | .beauftragter => true
  | .sonst => false

example : antragsberechtigt .bewerber = true ∧ antragsberechtigt (.bediensteter true) = true ∧
    antragsberechtigt (.bediensteter false) = false ∧ antragsberechtigt .beauftragter = true ∧ antragsberechtigt .sonst = false := by decide

/-- Was eine Untersuchung zum Gegenstand hat und wer sie begonnen hat (§ 40 Abs 1 und 3). -/
structure Untersuchung where
  /-- Ist eine Einzelperson betroffen (und nicht eine Personengruppe)? -/
  einzelperson : Bool
  /-- Kommt sie aus einem Antrag der oder des Beauftragten oder aus eigenem Entschluss der Kommission? -/
  vonAmts : Bool
  /-- Liegt die nachweisliche Zustimmung der betroffenen Person vor? -/
  zustimmung : Bool

/-- § 40 Abs 3: Bei Antrag der oder des Beauftragten oder eigenem Entschluss zu einer Einzelperson braucht es deren Zustimmung.
@key 20001756/p40@LST40036351/abs3 -/
def zustimmungFehlt (u : Untersuchung) : Bool := u.einzelperson && u.vonAmts && !u.zustimmung

example : zustimmungFehlt ⟨true, true, false⟩ = true := by decide
example : zustimmungFehlt ⟨true, true, true⟩ = false := by decide
example : zustimmungFehlt ⟨false, true, false⟩ = false := by decide
example : zustimmungFehlt ⟨true, false, false⟩ = false := by decide

/-- § 40 Abs 4: Wer nach Abs 2 Z 1 oder Z 2 lit a antragstellend ist (`eigeneBetroffenheit`), darf sich vertreten oder unterstützen
lassen; ein Vertretungsrecht besteht nicht, wenn persönliches Erscheinen erforderlich ist. ‚Unterstützen‘ bleibt dann zulässig: Der
Satz 2 spricht nur vom Vertretungsrecht.
@key 20001756/p40@LST40036351/abs4 -/
def vertretung (eigeneBetroffenheit : Bool) (erscheinenNoetig : Wertung) : Wertung :=
  (Wertung.ofBool eigeneBetroffenheit).und erscheinenNoetig.nicht

/-- Das Recht auf Unterstützung durch eine Vertrauensperson (§ 40 Abs 4 Satz 1). -/
def unterstuetzung (eigeneBetroffenheit : Bool) : Bool := eigeneBetroffenheit

example : vertretung true .nein = .ja ∧ vertretung true .ja = .nein ∧ vertretung false .nein = .nein ∧ vertretung true .offen = .offen := by
  decide
example : unterstuetzung true = true ∧ unterstuetzung false = false := by decide

/-- § 40 Abs 5: abgesonderte Befragung für die betroffene Bedienstete oder den betroffenen Bediensteten (Abs 2 Z 2 lit a) bei
sexueller Belästigung.
@key 20001756/p40@LST40036351/abs5 -/
def abgesonderteBefragung (betroffeneBedienstete sexuelleBelaestigung : Bool) : Bool := betroffeneBedienstete && sexuelleBelaestigung

example : abgesonderteBefragung true true = true ∧ abgesonderteBefragung true false = false ∧ abgesonderteBefragung false true = false := by
  decide

/-- Was die Kommission bei einer festgestellten Verletzung tun darf (§ 40 Abs 9). -/
inductive Befugnis where
  /-- Schriftlicher Vorschlag zur Verwirklichung der Gleichbehandlung. -/
  | vorschlag
  /-- Aufforderung, die Diskriminierung zu beenden. -/
  | beenden
  /-- Aufforderung, die verantwortliche Person dienst- oder disziplinarrechtlich zu verfolgen. -/
  | verfolgen
  deriving DecidableEq, Repr

/-- § 40 Abs 9: Die Befugnisse bestehen, wenn die Kommission der Auffassung ist, dass eine Verletzung vorliegt. Sonst gibt der Text
keine.
@key 20001756/p40@LST40036351/abs9 -/
def befugnisse (auffassungVerletzung : Bool) : List Befugnis :=
  if auffassungVerletzung then [.vorschlag, .beenden, .verfolgen] else []

example : befugnisse true = [.vorschlag, .beenden, .verfolgen] ∧ befugnisse false = [] := by decide

/-- `befugnisse` mit dem Tag des Gutachtens: vor dem 22. 7. 2026 nicht gerechnet (damals eine Pflicht, kein Recht). -/
def befugnisseAm (stichtag : Datum) (auffassungVerletzung : Bool) : Option (List Befugnis) :=
  if Datum.lt stichtag novelle then none else some (befugnisse auffassungVerletzung)

example : befugnisseAm ⟨2026, 7, 21⟩ true = none := by decide +kernel
example : befugnisseAm ⟨2026, 7, 22⟩ true = some [.vorschlag, .beenden, .verfolgen] := by decide +kernel

/-! ## Bestellung der Beauftragten (§ 43) -/

/-- Was vor der Bestellung der oder des Beauftragten von Land und Gemeinden oder der Stadt Graz vorliegen muss. -/
structure Bestellung where
  /-- Die oder der Beauftragte der Stadt Graz (Abs 3)? -/
  graz : Bool
  /-- Wurde öffentlich ausgeschrieben? -/
  ausgeschrieben : Bool
  /-- Wurde die Kommission gehört? -/
  kommissionGehoert : Bool
  /-- Wurde der Österreichische Städtebund, Landesgruppe Steiermark, gehört? -/
  staedtebundGehoert : Bool
  /-- Wurde der Steiermärkische Gemeindebund gehört? -/
  gemeindebundGehoert : Bool
  /-- Stimmt die zu bestellende Person zu? -/
  zustimmung : Bool

/-- Fehler einer Bestellung. -/
inductive Bestellfehler where
  /-- Keine öffentliche Ausschreibung (Abs 1 bzw. 3). -/
  | ausschreibung
  /-- Eine der drei Anhörungen fehlt (Abs 1; für Graz nicht angeordnet). -/
  | anhoerung
  /-- Keine Zustimmung (Abs 2). -/
  | zustimmung
  deriving DecidableEq, Repr

/-- § 43 Abs 1 bis 3. Für Graz verlangt Abs 3 die öffentliche Ausschreibung und ordnet Abs 2 sinngemäß an; die Anhörungen des Abs 1
nennt er nicht.
@key 20001756/p43@LST40036353/abs1
@key 20001756/p43@LST40036353/abs2/satz2
@key 20001756/p43@LST40036353/abs3 -/
def bestellfehler (b : Bestellung) : List Bestellfehler :=
  (if b.ausgeschrieben then [] else [.ausschreibung]) ++
  (if b.graz || (b.kommissionGehoert && b.staedtebundGehoert && b.gemeindebundGehoert) then [] else [.anhoerung]) ++
  (if b.zustimmung then [] else [.zustimmung])

example : bestellfehler ⟨false, true, true, true, true, true⟩ = [] := by decide
example : bestellfehler ⟨false, true, true, true, false, true⟩ = [.anhoerung] := by decide
example : bestellfehler ⟨true, true, false, false, false, true⟩ = [] := by decide
example : bestellfehler ⟨true, false, false, false, false, false⟩ = [.ausschreibung, .zustimmung] := by decide

/-- `bestellfehler` mit dem Tag der Bestellung: vor dem 22. 7. 2026 nicht gerechnet (damals keine Anhörung der Kommission). -/
def bestellfehlerAm (stichtag : Datum) (b : Bestellung) : Option (List Bestellfehler) :=
  if Datum.lt stichtag novelle then none else some (bestellfehler b)

example : bestellfehlerAm ⟨2026, 7, 21⟩ ⟨false, true, false, true, true, true⟩ = none := by decide +kernel
example : bestellfehlerAm ⟨2026, 7, 22⟩ ⟨false, true, false, true, true, true⟩ = some [.anhoerung] := by decide +kernel

/-- **Satz (Graz):** Für die Grazer Stelle hängen die Fehler nicht von den drei Anhörungen ab. -/
theorem graz_ohne_anhoerung (aus k s g z : Bool) :
    bestellfehler ⟨true, aus, k, s, g, z⟩ = bestellfehler ⟨true, aus, true, true, true, z⟩ := by
  simp [bestellfehler]

example : bestellfehler ⟨true, true, false, false, false, true⟩ = bestellfehler ⟨true, true, true, true, true, true⟩ :=
  graz_ohne_anhoerung true false false false true

/-! ## Kontaktpersonen (§ 47) -/

/-- § 47 Abs 1 Z 7 und Abs 4: Muss eine Gemeinde eine Kontaktperson bestellen? Ab fünfzehn Bediensteten ja (Abs 4). Darunter offen:
Abs 1 Z 7 ordnet Kontaktpersonen ‚für‘ Gemeinden ohne Schwelle an, Abs 4 nennt die Bestellung nur ab fünfzehn.
@key 20001756/p47@LST40030760/abs4 -/
def kontaktpersonPflicht (bedienstete : Nat) : Wertung := if 15 ≤ bedienstete then .ja else .offen

example : kontaktpersonPflicht 15 = .ja ∧ kontaktpersonPflicht 14 = .offen := by decide

/-- Eigenschaften der vorgeschlagenen Person, an die § 47 Abs 6 mit § 3 Z 3 anknüpft. -/
structure Kandidatur where
  /-- Ist sie Dienststellenleiterin oder Dienststellenleiter? -/
  leitet : Bool
  /-- Ist sie Vorgesetzte oder Vorgesetzter? -/
  vorgesetzt : Bool
  /-- Hat sie als Bedienstete auf Dienstgeberseite maßgebenden Einfluss auf Personalangelegenheiten oder Regelungen? -/
  massgebenderEinfluss : Wertung

/-- § 47 Abs 6 mit § 3 Z 3: Steht der Ausschluss der Vertretung der Dienstgeberseite der Bestellung nicht entgegen? Andere
Voraussetzungen prüft die Funktion nicht. Die Landesregierung und die oberste Dienstbehörde sind
Organe, keine Kandidatur.
@key 20001756/p47@LST40030760/abs6 -/
def bestellbar (k : Kandidatur) : Wertung :=
  ((Wertung.ofBool (k.leitet || k.vorgesetzt)).oder k.massgebenderEinfluss).nicht

example : bestellbar ⟨false, false, .nein⟩ = .ja := by decide
example : bestellbar ⟨true, false, .nein⟩ = .nein := by decide
example : bestellbar ⟨false, true, .offen⟩ = .nein := by decide
example : bestellbar ⟨false, false, .ja⟩ = .nein := by decide
example : bestellbar ⟨false, false, .offen⟩ = .offen := by decide

/-- § 47 Abs 2 und 3: Wer die Kontaktperson bestellt und wer vorschlagen darf. -/
inductive Bestellweg where
  /-- Landesregierung im Einvernehmen mit der Person, Vorschlag der Dienststellenleitung, Kommission hören (Abs 2). -/
  | land
  /-- Gemeinderat auf Vorschlag der Bürgermeisterin oder des Bürgermeisters (Abs 3 für Graz, Abs 4 für die Gemeinden). -/
  | gemeinderat
  deriving DecidableEq, Repr

/-- Wo die Kontaktperson tätig sein soll. -/
inductive Dienststelle where
  /-- Dienststelle des Landes (Abs 2). -/
  | land
  /-- Stadt Graz (Abs 3). -/
  | graz
  /-- Eine andere Gemeinde mit dieser Zahl von Bediensteten (Abs 4). -/
  | gemeinde (bedienstete : Nat)
  /-- Gemeindeverband: in Abs 2 bis 4 nicht genannt. -/
  | gemeindeverband

/-- § 47 Abs 2 bis 4. Die Mitteilung der Bestellung an die oder den Beauftragten verlangt Abs 4 für die Gemeinden. `none`: nicht
geregelt.
@key 20001756/p47@LST40030760/abs2
@key 20001756/p47@LST40030760/abs3 -/
def bestellweg : Dienststelle → Option Bestellweg
  | .land => some .land
  | .graz => some .gemeinderat
  | .gemeinde n => if 15 ≤ n then some .gemeinderat else none
  | .gemeindeverband => none

example : bestellweg .land = some .land ∧ bestellweg .graz = some .gemeinderat ∧ bestellweg (.gemeinde 15) = some .gemeinderat ∧
    bestellweg (.gemeinde 14) = none ∧ bestellweg .gemeindeverband = none := by decide

/-! ## Ruhen und Enden (§ 50) -/

/-- § 50 Abs 1 Z 2 lit c: Ruht die Funktion am Tag `tag` wegen einer Abwesenheit vom Dienst von `beginn` bis `ende`? Dauert die
Abwesenheit höchstens drei Monate: nein. Dauert sie länger: außerhalb der Abwesenheit nein, nach den ersten drei Monaten ja, in den
ersten drei Monaten offen (Lesart im Kopf). Vor dem 1. 6. 2023 offen. `ende` ist der letzte Tag der Abwesenheit.
@key 20001756/p50@LST40036355/abs1 -/
def ruhtWegenAbwesenheit (beginn ende tag : Datum) : Wertung :=
  if Datum.lt tag geltungsbeginn then .offen
  else if Datum.lt tag beginn || Datum.lt ende tag then .nein
  else if Datum.lt ende (beginn.plusMonate 3) then .nein
  else if Datum.le (beginn.plusMonate 3) tag then .ja
  else .offen

example : ruhtWegenAbwesenheit ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 2, 1⟩ = .nein := by decide +kernel
example : ruhtWegenAbwesenheit ⟨2020, 1, 1⟩ ⟨2020, 6, 30⟩ ⟨2020, 5, 1⟩ = .offen := by decide +kernel
example : ruhtWegenAbwesenheit ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 2, 1⟩ = .offen := by decide +kernel
example : ruhtWegenAbwesenheit ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 31⟩ = .offen := by decide +kernel
example : ruhtWegenAbwesenheit ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 4, 1⟩ = .ja := by decide +kernel
example : ruhtWegenAbwesenheit ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = .nein := by decide +kernel
example : ruhtWegenAbwesenheit ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2026, 12, 31⟩ = .nein := by decide +kernel

/-- § 50 Abs 1 Z 2 lit b und d: Außerdienststellung oder Präsenz-, Zivil- oder Ausbildungsdienst lassen die Funktion ruhen.
@key 20001756/p50@LST40036355/abs1 -/
def ruhtKraftStatus (ausserDienstGestellt wehrOderZivildienst : Bool) : Bool := ausserDienstGestellt || wehrOderZivildienst

example : ruhtKraftStatus true false = true ∧ ruhtKraftStatus false true = true ∧ ruhtKraftStatus false false = false := by decide

/-- Ereignisse, die eine Funktion beenden (§ 50 Abs 2). -/
inductive Ereignis where
  /-- Ablauf der Funktionsdauer (Z 1). -/
  | ablauf
  /-- Rechtskräftig verhängte Disziplinarstrafe (Z 2). -/
  | disziplinarstrafe
  /-- Ausscheiden aus dem öffentlichen Dienst (Z 3). -/
  | ausscheidenOeffentlich
  /-- Verzicht (Z 4). -/
  | verzicht
  /-- Ausscheiden aus dem Vertretungsbereich (Z 5). -/
  | ausscheidenBereich
  /-- Wegfall der Funktion, die Voraussetzung der Bestellung war (Z 6). -/
  | wegfallVoraussetzung

/-- § 50 Abs 2: Endet die Funktion durch das Ereignis? Das Ausscheiden aus dem Vertretungsbereich beendet nur die Funktion der
Kontaktperson.
@key 20001756/p50@LST40036355/abs2 -/
def beendet (kontaktperson : Bool) : Ereignis → Bool
  | .ausscheidenBereich => kontaktperson
  | _ => true

example : beendet false .ausscheidenBereich = false ∧ beendet true .ausscheidenBereich = true ∧ beendet false .verzicht = true ∧
    beendet false .disziplinarstrafe = true := by decide

/-- Die Gründe der Abberufung mit Bescheid (§ 50 Abs 3). -/
structure Abberufungsgruende where
  /-- Kann das Amt aus gesundheitlichen Gründen nicht mehr ausgeübt werden? -/
  gesundheit : Wertung
  /-- Wurden Pflichten grob verletzt oder dauernd vernachlässigt? -/
  pflichtverletzung : Wertung
  /-- Liegt ein mit der Stellung unvereinbares Verhalten vor? -/
  unvereinbar : Wertung
  /-- Rechtskräftige strafrechtliche Verurteilung durch ein ordentliches Gericht (Tatsache). -/
  verurteilt : Bool

/-- § 50 Abs 3: Hat das für die Bestellung zuständige Organ das Recht zur Abberufung? Eine Pflicht ordnet der Text nicht an.
@key 20001756/p50@LST40036355/abs3 -/
def abberufungsrecht (g : Abberufungsgruende) : Wertung :=
  g.gesundheit.oder (g.pflichtverletzung.oder (g.unvereinbar.oder (Wertung.ofBool g.verurteilt)))

example : abberufungsrecht ⟨.nein, .nein, .nein, true⟩ = .ja := by decide
example : abberufungsrecht ⟨.offen, .nein, .nein, false⟩ = .offen := by decide
example : abberufungsrecht ⟨.nein, .nein, .nein, false⟩ = .nein := by decide
example : abberufungsrecht ⟨.offen, .ja, .nein, false⟩ = .ja := by decide

/-- **Satz:** Eine rechtskräftige Verurteilung eröffnet das Recht zur Abberufung, auch wenn alle Wertungen offen oder verneint sind. -/
theorem verurteilung_genuegt (g : Abberufungsgruende) (h : g.verurteilt = true) : abberufungsrecht g = .ja := by
  cases g with
  | mk a b c v =>
    subst h
    cases a <;> cases b <;> cases c <;> rfl

example : abberufungsrecht ⟨.nein, .offen, .nein, true⟩ = .ja := verurteilung_genuegt _ rfl

/-!
@nicht-modelliert 20001756/p39/abs7/satz4: Fundstellenvermerk.
@nicht-modelliert 20001756/p39@LST40036350/abs3: beratende Stimme ohne Rechtsfolge für den Beschluss (in `beschluss` erwähnt).
@nicht-modelliert 20001756/p39@LST40036350/abs4: Geschäftsordnung.
@nicht-modelliert 20001756/p39@LST40036350/abs5: Geschäftsstelle, Organisation.
@nicht-modelliert 20001756/p39@LST40036350/abs6: Beiziehung von Fachleuten.
@nicht-modelliert 20001756/p39@LST40036350/abs7/satz3: Sitzungen sind nicht öffentlich; keine Rechtsfolge im Modell.
@nicht-modelliert 20001756/p43@LST40036353/abs2/satz1: Bedachtnahme auf Erfahrung.
@nicht-modelliert 20001756/p43@LST40036353/abs2/satz3: Wiederbestellung unter Bedachtnahme auf die Voraussetzungen.
@nicht-modelliert 20001756/p47@LST40030760/abs1: Liste der Dienststellen, für die Kontaktpersonen zu bestellen sind.
@nicht-modelliert 20001756/p47@LST40030760/abs5: gemeinsame Kontaktperson, Zweckmäßigkeit.
@nicht-modelliert 20001756/p40@LST40036351/abs1: Gegenstand des Gutachtens; der Antrag selbst wird in Abs 2 und 6 gerechnet.
@nicht-modelliert 20001756/p40@LST40036351/abs6: Fristen, in `StmkLGlBG/Fristen.lean`.
@nicht-modelliert 20001756/p40@LST40036351/abs7: Benachrichtigung, in `StmkLGlBG/Berichte.lean`.
@nicht-modelliert 20001756/p40@LST40036351/abs8: Frist, in `StmkLGlBG/Fristen.lean`.
@nicht-modelliert 20001756/p40@LST40036351/abs10: Frist, in `StmkLGlBG/Fristen.lean`.
@nicht-modelliert 20001756/p40@LST40036351/abs11: Berichtsfolge, in `StmkLGlBG/Berichte.lean`.
-/

end AustrianLawLean.StmkLGlBG.Organe
