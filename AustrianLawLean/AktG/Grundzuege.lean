import AustrianLawLean.UGB.Unternehmer

/-!
# Aktiengesellschaft: Grundkapital, Organe, Mehrheiten (§§ 1, 7, 8, 28a, 34, 70, 75, 84, 86, 90, 105, 121, 146 AktG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 1 (`NOR40109134`), § 7 (`NOR12040509`), § 8
(`NOR40130125`), § 28a (`NOR12040517`), § 34 (`NOR40130132`), § 49 (`NOR40109179`), § 70 (`NOR40109204`), § 75
(`NOR40258375`), § 84 (`NOR40173818`), § 86 (`NOR40277158`), § 90 (`NOR40167752`), § 105 (`NOR40130140`), § 121
(`NOR40109258`), § 146 (`NOR40109267`).

Zitate:
* **§ 1 AktG:** „Die Aktiengesellschaft ist eine Gesellschaft mit eigener Rechtspersönlichkeit, deren
  Gesellschafter mit Einlagen auf das in Aktien zerlegte Grundkapital beteiligt sind, ohne persönlich für die
  Verbindlichkeiten der Gesellschaft zu haften.“
* **§ 7 AktG:** „Der Mindestnennbetrag des Grundkapitals ist 70 000 Euro.“
* **§ 8 Abs 1 bis 3 AktG:** „(1) Aktien können entweder als Nennbetragsaktien oder als Stückaktien begründet
  werden. Beide Aktienarten dürfen in der Gesellschaft nicht nebeneinander bestehen. (2) Nennbetragsaktien
  müssen auf mindestens einen Euro oder auf ein Vielfaches davon lauten. […] (3) Stückaktien haben keinen
  Nennbetrag. […] Der auf eine einzelne Aktie entfallende anteilige Betrag des Grundkapitals muß mindestens
  einen Euro betragen.“
* **§ 28a Abs 1 AktG:** „Der eingeforderte Betrag muß mindestens ein Viertel des geringsten Ausgabebetrags
  und bei Ausgabe der Aktien für einen höheren als diesen auch den Mehrbetrag umfassen.“
* **§ 34 Abs 1 AktG:** „Vor der Eintragung in das Firmenbuch besteht die Aktiengesellschaft als solche nicht.
  Wird vorher im Namen der Gesellschaft gehandelt, so haften die Handelnden persönlich zur ungeteilten Hand
  (Gesamtschuldner).“
* **§ 49 Abs 1 AktG:** „Die Verpflichtung der Aktionäre zur Leistung der Einlagen wird durch den
  Ausgabebetrag der Aktien begrenzt.“
* **§ 70 AktG:** „(1) Der Vorstand hat unter eigener Verantwortung die Gesellschaft so zu leiten, wie das Wohl
  des Unternehmens unter Berücksichtigung der Interessen der Aktionäre und der Arbeitnehmer sowie des
  öffentlichen Interesses es erfordert. (2) Der Vorstand kann aus einer oder mehreren Personen bestehen.“
* **§ 75 Abs 1 Satz 1 und 2, Abs 2 AktG:** „(1) Vorstandsmitglieder bestellt der Aufsichtsrat auf höchstens
  fünf Jahre. Wenn die Bestellung eines Vorstandsmitglieds auf eine bestimmte längere Zeit, auf unbestimmte
  Zeit oder ohne Zeitangabe erfolgt, ist sie fünf Jahre wirksam. […] (2) Eine juristische Person oder eine
  Personengesellschaft (offene Gesellschaft, Kommanditgesellschaft) kann nicht zum Vorstandsmitglied bestellt
  werden.“
* **§ 84 Abs 1 Satz 1 und Abs 2 AktG:** „(1) Die Vorstandsmitglieder haben bei ihrer Geschäftsführung die
  Sorgfalt eines ordentlichen und gewissenhaften Geschäftsleiters anzuwenden. […] (2) Vorstandsmitglieder,
  die ihre Obliegenheiten verletzen, sind der Gesellschaft zum Ersatz des daraus entstehenden Schadens als
  Gesamtschuldner verpflichtet. Sie können sich von der Schadenersatzpflicht durch den Gegenbeweis befreien,
  daß sie die Sorgfalt eines ordentlichen und gewissenhaften Geschäftsleiters angewendet haben.“
* **§ 86 Abs 1 AktG:** „Der Aufsichtsrat besteht aus drei natürlichen Personen. Die Satzung kann eine höhere
  Zahl, höchstens jedoch 20, festsetzen.“
* **§ 90 Abs 1 Satz 1 AktG:** „Die Aufsichtsratsmitglieder können nicht zugleich Vorstandsmitglieder oder
  dauernd Vertreter von Vorstandsmitgliedern der Gesellschaft oder ihrer Tochterunternehmen ( § 189a Z 7 UGB )
  sein.“
* **§ 105 Abs 3 Satz 1 und 3 AktG:** „Die Hauptversammlung ist einzuberufen, wenn Aktionäre, deren Anteile
  zusammen fünf vom Hundert des Grundkapitals erreichen, die Einberufung schriftlich unter Vorlage der
  Tagesordnung und eines Beschlussvorschlags zu jedem Tagesordnungspunkt verlangen; das Verlangen ist zu
  begründen. […] Die Antragsteller müssen seit mindestens drei Monaten vor Antragstellung Inhaber der Aktien
  sein und die Aktien bis zur Entscheidung über den Antrag halten.“
* **§ 121 Abs 2 Satz 1 AktG:** „Die Beschlüsse der Hauptversammlung bedürfen der Mehrheit der abgegebenen
  Stimmen (einfache Stimmenmehrheit), soweit nicht Gesetz oder Satzung eine größere Mehrheit oder noch andere
  Erfordernisse vorschreiben.“
* **§ 146 Abs 1 Satz 1 und 2 AktG:** „Der Beschluß der Hauptversammlung bedarf einer Mehrheit, die mindestens
  drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt. Die Satzung kann diese Mehrheit
  durch eine andere Kapitalmehrheit, für eine Änderung des Gegenstandes des Unternehmens jedoch nur durch eine
  größere Kapitalmehrheit ersetzen.“ (§ 146 steht im Abschnitt „Satzungsänderung“.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (4. Dezember 2026), jeweils `--gericht Justiz`: `ris.py judikatur "AktG §7"` (keine Treffer),
`"AktG §34"`, `"AktG §84"`.

* **OGH RS0022293** (`ECLI:AT:OGH0002:1981:RS0022293`), zu § 34 Abs 1 AktG und § 1175 ABGB: »Nehmen Personen, die zu
  einem bestimmten Zweck eine Gesellschaft mit eigener Rechtspersönlichkeit gründen wollen, eine diesem Zweck
  dienende Geschäftstätigkeit auf, bevor sie noch einen formgültigen Vorgründungsvertrag oder
  Gesellschaftsvertrag abgeschlossen haben, so entsteht eine Gesellschaft bürgerlichen Rechts oder offene
  Handelsgesellschaft […].« Das Modell fasst nur die Haftung der Handelnden (§ 34 Abs 1); die Einordnung als
  Gesellschaft bürgerlichen Rechts steht in `ABGB/Gesellschaft.lean`.
* **OGH RS0123385** (2Ob65/08k, `ECLI:AT:OGH0002:2008:RS0123385`), zu §§ 21, 34 AktG: »Die Voraktiengesellschaft
  wird durch den Vorstand der Aktiengesellschaft vertreten.« Nicht modelliert.
* **OGH RS0049459** (`ECLI:AT:OGH0002:1973:RS0049459`), zu § 84 AktG: »Das Vorstandsmitglied ist auch bei nur
  leichtem Verschulden zum Ersatz des von ihm herbeigeführten Schadens verpflichtet, seine Haftung ist aber
  keine Erfolgshaftung.« Im Modell: `vorstandHaftet` ohne Abstufung nach Verschuldensgrad.
* **OGH RS0049458** (`ECLI:AT:OGH0002:1973:RS0049458`): »Eine Sorgfaltsverletzung liegt daher nicht vor, wenn im
  Zeitpunkt der Vornahme des Geschäfts die Möglichkeit oder die naheliegende Wahrscheinlichkeit bestand, daß
  sich das Geschäft für die Gesellschaft als günstig erweisen werde.« Im Modell Teil des Parameters
  `sorgfaltBewiesen`.

## Befunde

* **70 000 Euro, ein Viertel sofort (`mindestkapital_einzahlung`):** Eine Aktiengesellschaft braucht mindestens
  70 000 Euro Grundkapital (§ 7). Bei Ausgabe der Aktien zum geringsten Ausgabebetrag müssen bei der
  Gründung mindestens ein Viertel davon eingefordert sein, also bei 70 000 Euro mindestens 17 500 Euro
  (§ 28a Abs 1). 69 999 Euro genügen nicht (`grundkapital_beispiele`).
* **Aktionäre haften nur mit ihrer Einlage (`aktionaer_nie_mehr_als_ausgabebetrag`):** Der Aktionär schuldet
  höchstens den Ausgabebetrag seiner Aktien (§ 49 Abs 1); für Gesellschaftsschulden haftet er nicht
  persönlich (§ 1).
* **Vor der Eintragung haften die Handelnden (`vor_eintragung_haften_handelnde`):** Die AG besteht vor der
  Eintragung nicht; wer vorher in ihrem Namen handelt, haftet persönlich und zur ungeteilten Hand; Aktien
  dürfen vorher nicht ausgegeben werden (§ 34 Abs 4, `aktienausgabe_nur_nach_eintragung`).
* **Satzungsänderung ist im Regelfall strenger als der einfache Beschluss (`satzungsaenderung_strenger_als_einfach`):** Eine
  Satzungsänderung braucht, wenn die Satzung nichts anderes bestimmt, die einfache Stimmenmehrheit und mindestens drei Viertel des bei der
  Beschlussfassung vertretenen Grundkapitals (§ 146 Abs 1, ersetzbar durch die Satzung; Modell:
  Regelfall); 70 Prozent Ja-Kapital reichen nicht (`mehrheiten_beispiele`).
* **Ein Vorstand allein, Aufsichtsrat zu dritt (`organe_beispiele`):** Der Vorstand kann aus einer Person
  bestehen, der Aufsichtsrat hat mindestens drei und (nach der Satzung) höchstens 20 Mitglieder. Niemand kann
  zugleich Vorstand und Aufsichtsrat sein (§ 90 Abs 1, ausgenommen die befristete Vertretung nach Abs 2:
  nicht modelliert); eine Gesellschaft kann nicht Vorstand sein (§ 75 Abs 2). Eine Bestellung auf zehn Jahre
  gilt nur fünf Jahre (`bestellung_hoechstens_fuenf_jahre`).

**Annahmen:** (1) Beträge in Cent, Ausgabe der Aktien zum geringsten Ausgabebetrag (kein Aufgeld), ganze
Einzahlung in Geld. (2) „Abgegebene Stimmen“ sind die Ja- und Nein-Stimmen; Enthaltungen sind nicht
abgegeben. (3) Ja-Stimmen und Ja-Kapital sind getrennte Parameter, weil das Stimmrecht nach § 12 AktG
(Satzungsbeschränkungen möglich) vom Kapital abweichen kann.

## Nicht modelliert

* Die Gründung im Einzelnen (§§ 2 bis 32: Gründer, Satzung, Aktienarten, Stimmrecht, Sacheinlagen, Gründungsprüfung, Anmeldung, Konzern) steht in
  den Modulen `AktG.GruenderFirma`, `AktG.FormKonzern`, `AktG.Inhaberaktien`, `AktG.Stimmrecht`, `AktG.Satzung` und `AktG.PruefungAnmeldung`.
  Nicht modelliert sind Kapitalerhöhung und -herabsetzung, bedingtes und genehmigtes Kapital, eigene Aktien und Kapitalerhaltung.
* Zusammenwirken der Organe im Einzelnen: Aufgaben des Aufsichtsrats (§ 95), Zustimmungsvorbehalte,
  Arbeitnehmervertreter, Geschlechterquote und Höchstzahl der Mandate (§ 86 Abs 2 bis 9), Wahl und
  Abberufung (§ 87), Vergütung, Einberufung und Ablauf der Hauptversammlung (§§ 104 ff), Anfechtung und
  Nichtigkeit von Beschlüssen, Sonderprüfung, börsenotierte Gesellschaften.
* Dass Aufsichtsratsmitglieder natürliche Personen sind (§ 86 Abs 1): `aufsichtsratGroesseOk` prüft nur
  die Zahl.
* Haftung des Aufsichtsrats, Haftung gegenüber Dritten, Beweislast im Einzelnen, unternehmerische
  Entscheidung (§ 84 Abs 1a), Ausschluss der Ersatzpflicht (§ 84 Abs 4).
* Die Europäische Gesellschaft (SE) und die Unterschiede zur GmbH und FlexCo.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 7, 8, 28a, 34, 49, 70, 75, 84, 86, 90, 105, 121, 146 AktG, OGH RS0022293, RS0049459 | `mindestkapital_einzahlung`, `satzungsaenderung_strenger_als_einfach`, `aktionaer_nie_mehr_als_ausgabebetrag`

namespace AustrianLawLean.AktG.Grundzuege

/-- Mindestnennbetrag des Grundkapitals in Cent (§ 7: 70 000 Euro). -/
def mindestGrundkapital : Nat := 7000000

/-- § 7: Das Grundkapital muss mindestens 70 000 Euro betragen (Cent). -/
def grundkapitalOk (grundkapital : Nat) : Bool := decide (mindestGrundkapital ≤ grundkapital)

/-- Die beiden Aktienarten des § 8 Abs 1. -/
inductive Aktienart where
  /-- Nennbetragsaktie (§ 8 Abs 2). -/
  | nennbetrag
  /-- Stückaktie (§ 8 Abs 3). -/
  | stueck
  deriving DecidableEq, Repr

/-- § 8 Abs 2 und 3: Eine Nennbetragsaktie lautet auf mindestens einen Euro oder ein Vielfaches davon; bei
    der Stückaktie muss der anteilige Betrag des Grundkapitals mindestens einen Euro betragen (Cent). -/
def aktieOk (art : Aktienart) (betrag : Nat) : Bool :=
  match art with
  | .nennbetrag => decide (100 ≤ betrag) && decide (betrag % 100 = 0)
  | .stueck => decide (100 ≤ betrag)

/-- § 8 Abs 1 Satz 2 und Abs 3 Satz 2: Beide Aktienarten dürfen nicht nebeneinander bestehen; jede Aktie
    muss die Mindestbeträge erfüllen; bei Stückaktien ist jede Aktie „am Grundkapital in gleichem Umfang
    beteiligt“, alle Stückaktien haben also denselben anteiligen Betrag. Das Grundkapital ist in Aktien
    zerlegt (§ 1), die leere Liste ist daher keine zulässige Aktienstruktur. Die Beträge sind die
    Nennbeträge bzw. die anteiligen Beträge des Grundkapitals in Cent. -/
def aktienOk (as : List (Aktienart × Nat)) : Bool :=
  match as with
  | [] => false
  | a :: _ =>
    as.all (fun x => aktieOk x.1 x.2) &&
      (as.all (fun x => x.1 == Aktienart.nennbetrag) ||
        (as.all (fun x => x.1 == Aktienart.stueck) && as.all (fun x => x.2 == a.2)))

/-- § 28a Abs 1: Der eingeforderte Betrag (hier bei Ausgabe zum geringsten Ausgabebetrag) muss mindestens
    ein Viertel des geringsten Ausgabebetrags umfassen. -/
def einforderungOk (geringsterAusgabebetrag eingefordert : Nat) : Bool :=
  decide (geringsterAusgabebetrag ≤ 4 * eingefordert)

/-- § 34 Abs 1: Vor der Eintragung in das Firmenbuch besteht die AG als solche nicht. -/
def gesellschaftBesteht (eingetragen : Bool) : Bool := eingetragen

/-- § 34 Abs 1 Satz 2: Wer vor der Eintragung im Namen der Gesellschaft handelt, haftet persönlich zur
    ungeteilten Hand. -/
def handelndeHaften (eingetragen : Bool) : Bool := !eingetragen

/-- § 34 Abs 4: Aktien dürfen vor der Eintragung nicht ausgegeben werden. -/
def aktienausgabeZulaessig (eingetragen : Bool) : Bool := eingetragen

/-- § 49 Abs 1: Die Verpflichtung des Aktionärs zur Leistung der Einlage ist durch den Ausgabebetrag
    begrenzt; was er noch schuldet, ist höchstens der Ausgabebetrag abzüglich des Eingezahlten (Cent). -/
def hoechstverpflichtung (ausgabebetrag eingezahlt : Nat) : Nat := ausgabebetrag - eingezahlt

/-- § 70 Abs 2: Der Vorstand kann aus einer oder mehreren Personen bestehen (mindestens eine). -/
def vorstandGroesseOk (anzahl : Nat) : Bool := decide (1 ≤ anzahl)

/-- § 75 Abs 2: Zum Vorstandsmitglied kann nur eine natürliche Person bestellt werden, nicht eine juristische
    Person oder Personengesellschaft. -/
def vorstandsmitgliedMoeglich (natuerlichePerson : Bool) : Bool := natuerlichePerson

/-- § 75 Abs 1 Satz 1 und 2: Die Bestellung dauert höchstens fünf Jahre; längere, unbestimmte oder ohne
    Zeitangabe erfolgte Bestellungen sind fünf Jahre wirksam (Jahre; `none` = ohne Zeitangabe). -/
def wirksameBestellungsdauer (vereinbarteJahre : Option Nat) : Nat :=
  match vereinbarteJahre with
  | none => 5
  | some j => min j 5

/-- § 86 Abs 1: Der Aufsichtsrat besteht aus drei (nach der Satzung bis zu 20) Mitgliedern. Das Gesetz
    verlangt natürliche Personen; das prüft diese Funktion nicht (sie sieht nur die Zahl), die Eigenschaft
    „natürliche Person“ ist nicht modelliert. -/
def aufsichtsratGroesseOk (anzahl : Nat) : Bool := decide (3 ≤ anzahl) && decide (anzahl ≤ 20)

/-- § 90 Abs 1 Satz 1: Aufsichtsratsmitglieder können nicht zugleich Vorstandsmitglieder sein (Regelfall;
    die befristete Vertretung nach Abs 2 ist nicht modelliert). -/
def kannAufsichtsratSein (zugleichVorstand : Bool) : Bool := !zugleichVorstand

/-- § 121 Abs 2: Einfache Stimmenmehrheit, wenn mehr Ja- als Nein-Stimmen abgegeben wurden
    (Stimmengleichheit genügt nicht; Enthaltungen sind nicht abgegeben). -/
def einfacheMehrheit (ja nein : Nat) : Bool := decide (nein < ja)

/-- § 146 Abs 1: Das Ja-Kapital muss mindestens drei Viertel des bei der Beschlussfassung vertretenen
    Grundkapitals umfassen (Regelfall, durch die Satzung abänderbar). Ist kein Kapital vertreten, gibt es
    keinen Beschluss (0 von 0 genügt nicht). Mehr Ja-Kapital als vertretenes gibt es nicht: keine Antwort (`none`). -/
def dreiViertelKapital (jaKapital vertretenesKapital : Nat) : Option Bool :=
  if vertretenesKapital < jaKapital then none else
  some (decide (0 < vertretenesKapital) && decide (3 * vertretenesKapital ≤ 4 * jaKapital))

/-- § 146 Abs 1 mit § 121 Abs 2: Eine Satzungsänderung ist beschlossen, wenn die einfache Stimmenmehrheit und
    drei Viertel des vertretenen Grundkapitals erreicht sind (Regelfall). Mehr Ja-Kapital als vertretenes: `none`. -/
def satzungsaenderungBeschlossen (ja nein jaKapital vertretenesKapital : Nat) : Option Bool :=
  (dreiViertelKapital jaKapital vertretenesKapital).map (einfacheMehrheit ja nein && ·)

/-- Fünf vom Hundert des Grundkapitals, für die Minderheitsrechte (§§ 105 Abs 3, 196 Abs 2, 206 Abs 2): die Anteile erreichen
    sie. Ein Grundkapital von null gibt es nicht (§ 7); dann ist nichts erreicht. -/
def fuenfVomHundert (anteil grundkapital : Nat) : Bool :=
  decide (0 < grundkapital) && decide (grundkapital ≤ 20 * anteil)

/-- § 105 Abs 3: Aktionäre können die Einberufung der Hauptversammlung verlangen, wenn ihre Anteile zusammen
    fünf vom Hundert des Grundkapitals erreichen und sie die Aktien seit mindestens drei Monaten halten.
    Ein Grundkapital von null gibt es nicht (§ 7); damit genügt auch kein Anteil von null. -/
def einberufungVerlangen (anteil grundkapital besitzMonate : Nat) : Bool :=
  fuenfVomHundert anteil grundkapital && decide (3 ≤ besitzMonate)

/-- § 84 Abs 2: Ein Vorstandsmitglied, das seine Obliegenheiten verletzt, haftet der Gesellschaft, es sei
    denn, es beweist, dass es die Sorgfalt eines ordentlichen und gewissenhaften Geschäftsleiters
    angewendet hat. -/
def vorstandHaftet (obliegenheitVerletzt sorgfaltBewiesen : Bool) : Bool :=
  obliegenheitVerletzt && !sorgfaltBewiesen

/-- § 7 und § 28a Abs 1: Wer die Einforderung für das Mindestgrundkapital erfüllt, hat mindestens
    17 500 Euro (1 750 000 Cent) eingefordert. -/
theorem mindestkapital_einzahlung (eingefordert : Nat)
    (h : einforderungOk mindestGrundkapital eingefordert = true) : 1750000 ≤ eingefordert := by
  have h' := of_decide_eq_true h
  simp only [mindestGrundkapital] at h'
  omega

/-- § 49 Abs 1: Der Aktionär schuldet nie mehr als den Ausgabebetrag. -/
theorem aktionaer_nie_mehr_als_ausgabebetrag (ausgabebetrag eingezahlt : Nat) :
    hoechstverpflichtung ausgabebetrag eingezahlt ≤ ausgabebetrag := by
  simp [hoechstverpflichtung]

/-- § 34 Abs 1 und 4: Vor der Eintragung besteht die AG nicht, die Handelnden haften, und Aktien dürfen
    nicht ausgegeben werden; nach der Eintragung ist es umgekehrt (die Handelnden haften nach § 34 nicht
    mehr, Aktien dürfen ausgegeben werden). -/
theorem vor_eintragung_haften_handelnde (e : Bool) :
    handelndeHaften e = !gesellschaftBesteht e ∧ aktienausgabeZulaessig e = gesellschaftBesteht e := by
  simp [handelndeHaften, gesellschaftBesteht, aktienausgabeZulaessig]

/-- § 34 Abs 4: Aktien dürfen nur ausgegeben werden, wenn die AG besteht. -/
theorem aktienausgabe_nur_nach_eintragung (e : Bool) (h : aktienausgabeZulaessig e = true) :
    gesellschaftBesteht e = true := by
  simpa [aktienausgabeZulaessig, gesellschaftBesteht] using h

/-- § 146 Abs 1 (Regelfall): Eine Satzungsänderung braucht, wenn die Satzung nichts anderes bestimmt, die
    einfache Stimmenmehrheit und die Dreiviertel-Kapitalmehrheit, ist also im Regelfall nie leichter zu
    erreichen als ein einfacher Beschluss. Die Satzung kann die Kapitalmehrheit nach § 146 Abs 1 Satz 2
    durch eine andere ersetzen (hier nicht modelliert), für eine Änderung des Gegenstands des
    Unternehmens nur durch eine größere. -/
theorem satzungsaenderung_strenger_als_einfach (ja nein jaK vertreten : Nat)
    (h : satzungsaenderungBeschlossen ja nein jaK vertreten = some true) :
    einfacheMehrheit ja nein = true ∧ 3 * vertreten ≤ 4 * jaK := by
  by_cases hv : vertreten < jaK
  · simp [satzungsaenderungBeschlossen, dreiViertelKapital, hv] at h
  · simp [satzungsaenderungBeschlossen, dreiViertelKapital, hv] at h
    exact ⟨h.1, h.2.2⟩

/-- § 75 Abs 1: Die wirksame Bestellungsdauer ist nie länger als fünf Jahre. -/
theorem bestellung_hoechstens_fuenf_jahre (v : Option Nat) : wirksameBestellungsdauer v ≤ 5 := by
  cases v <;> simp [wirksameBestellungsdauer] <;> omega

/-- Grundkapital und Einzahlung (§§ 7, 28a): 70 000 Euro genügen, 69 999 Euro nicht. Bei 70 000 Euro
    reichen 17 500 Euro Einforderung, 17 499 Euro nicht. Aktien: Nennbetragsaktien zu 1 Euro (100 Cent) sind
    in Ordnung, eine zu 1,50 Euro nicht; Stückaktien mit 1 Euro Anteil ja, mit 0,99 Euro nicht; beide Arten
    nebeneinander nie. -/
theorem grundkapital_beispiele :
    grundkapitalOk 7000000 = true ∧ grundkapitalOk 6999900 = false ∧
    einforderungOk 7000000 1750000 = true ∧ einforderungOk 7000000 1749900 = false ∧
    aktieOk .nennbetrag 100 = true ∧ aktieOk .nennbetrag 150 = false ∧
    aktieOk .stueck 100 = true ∧ aktieOk .stueck 99 = false ∧
    aktienOk [(.nennbetrag, 100), (.nennbetrag, 500)] = true ∧
    aktienOk [(.nennbetrag, 100), (.stueck, 100)] = false ∧
    aktienOk [(.stueck, 100), (.stueck, 100)] = true ∧
    aktienOk [(.stueck, 100), (.stueck, 500)] = false ∧ aktienOk [] = false := by
  decide

/-- Die Organe (§§ 70, 75, 86, 90): Ein Vorstand, drei bis 20 Aufsichtsräte; wer Vorstand ist, kann nicht
    Aufsichtsrat sein; nur natürliche Personen sind Vorstand; Bestellung auf zehn Jahre wirkt fünf Jahre,
    auf drei Jahre drei, ohne Angabe fünf. -/
theorem organe_beispiele :
    vorstandGroesseOk 1 = true ∧ vorstandGroesseOk 0 = false ∧
    aufsichtsratGroesseOk 3 = true ∧ aufsichtsratGroesseOk 2 = false ∧
    aufsichtsratGroesseOk 20 = true ∧ aufsichtsratGroesseOk 21 = false ∧
    kannAufsichtsratSein false = true ∧ kannAufsichtsratSein true = false ∧
    vorstandsmitgliedMoeglich true = true ∧ vorstandsmitgliedMoeglich false = false ∧
    wirksameBestellungsdauer (some 10) = 5 ∧ wirksameBestellungsdauer (some 3) = 3 ∧
    wirksameBestellungsdauer none = 5 := by
  decide

/-- Mehrheiten (§§ 121, 146, 105): 60 gegen 40 Stimmen ist ein einfacher Beschluss, 50 gegen 50 nicht. Eine
    Satzungsänderung mit 80 Prozent Ja-Kapital ist beschlossen, mit 70 Prozent nicht (obwohl die einfache
    Mehrheit erreicht ist), mit genau 75 Prozent ja. Fünf Prozent des Grundkapitals, drei Monate gehalten,
    erzwingen die Einberufung; knapp unter fünf Prozent oder zwei Monate nicht. Ein Vorstand haftet bei
    Pflichtverletzung, es sei denn, er beweist die Sorgfalt. -/
theorem mehrheiten_beispiele :
    einfacheMehrheit 60 40 = true ∧ einfacheMehrheit 50 50 = false ∧
    satzungsaenderungBeschlossen 80 20 800 1000 = some true ∧
    satzungsaenderungBeschlossen 70 30 700 1000 = some false ∧
    einfacheMehrheit 70 30 = true ∧
    satzungsaenderungBeschlossen 75 25 750 1000 = some true ∧
    einberufungVerlangen 350000 7000000 3 = true ∧ einberufungVerlangen 349900 7000000 3 = false ∧
    einberufungVerlangen 350000 7000000 2 = false ∧
    vorstandHaftet true false = true ∧ vorstandHaftet true true = false ∧
    vorstandHaftet false false = false ∧
    satzungsaenderungBeschlossen 1 0 0 0 = some false ∧ dreiViertelKapital 0 0 = some false ∧ dreiViertelKapital 101 100 = none ∧
    satzungsaenderungBeschlossen 60 40 101 100 = none ∧ dreiViertelKapital 100 100 = some true ∧ dreiViertelKapital 1 1 = some true ∧
    einberufungVerlangen 0 0 3 = false := by
  decide

/-- Die AG ist als Rechtsform des § 2 UGB immer Unternehmer. -/
theorem ag_ist_unternehmer :
    UGB.Unternehmer.istUnternehmer { rechtsform := .kapitalgesellschaftOderAehnlich } = true :=
  UGB.Unternehmer.kraftRechtsform_ist_unternehmer _ rfl

/-- § 105 Abs 3, § 196 Abs 2, § 206 Abs 2: genau ein Zwanzigstel genügt, auch bei sehr kleinem Grundkapital; darunter und
    bei Grundkapital null nicht. -/
theorem fuenf_vom_hundert_grenze :
    fuenfVomHundert 1 20 = true ∧ fuenfVomHundert 1 1 = true ∧ fuenfVomHundert 1 21 = false
      ∧ fuenfVomHundert 0 0 = false := by decide

end AustrianLawLean.AktG.Grundzuege
