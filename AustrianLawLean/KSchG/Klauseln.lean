import AustrianLawLean.KSchG.Geltungsbereich

/-!
# Unzulässige Vertragsbestandteile (§ 6 KSchG)

Fassung: RIS, geltende Fassung vom 4. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz
(Gesetzesnummer `10002462`): § 6 (`NOR40274264`, seit 1. Jänner 2026). Künftige Fassungen (Abfrage mit
`--datum 2028-01-01`): keine. § 6a steht in `Geltungsbereich.lean`.

Zitate (Auszüge; Abs 1 hat 15 Ziffern, Abs 2 sieben, hier die modellierten):
* **§ 6 Abs 1 KSchG:** „Für den Verbraucher sind besonders solche Vertragsbestimmungen im Sinn des § 879 ABGB
  jedenfalls nicht verbindlich, nach denen 1. sich der Unternehmer eine unangemessen lange oder nicht
  hinreichend bestimmte Frist ausbedingt, während deren er einen Vertragsantrag des Verbrauchers annehmen
  oder ablehnen kann oder während deren der Verbraucher an den Vertrag gebunden ist; […] 4. eine vom
  Verbraucher dem Unternehmer oder einem Dritten abzugebende Anzeige oder Erklärung einer strengeren Form
  als der Schriftform oder besonderen Zugangserfordernissen zu genügen hat; 5. dem Unternehmer auf sein
  Verlangen für seine Leistung ein höheres als das bei der Vertragsschließung bestimmte Entgelt zusteht,
  es sei denn, daß der Vertrag bei Vorliegen der vereinbarten Voraussetzungen für eine Entgeltänderung auch
  eine Entgeltsenkung vorsieht, daß die für die Entgeltänderung maßgebenden Umstände im Vertrag umschrieben
  und sachlich gerechtfertigt sind sowie daß ihr Eintritt nicht vom Willen des Unternehmers abhängt. […]
  7. ein dem Verbraucher nach dem Gesetz zustehendes Zurückbehaltungsrecht ausgeschlossen oder
  eingeschränkt wird; […] 9. eine Pflicht des Unternehmers zum Ersatz eines Schadens an der Person
  ausgeschlossen oder eingeschränkt wird oder eine Pflicht des Unternehmers zum Ersatz sonstiger Schäden
  für den Fall ausgeschlossen oder eingeschränkt wird, daß er oder eine Person, für die er einzustehen hat,
  den Schaden vorsätzlich oder grob fahrlässig verschuldet hat; […] 13. die im Fall des Verzugs des
  Verbrauchers zu zahlenden Zinsen den für den Fall vertragsgemäßer Zahlung vereinbarten Zinssatz um mehr
  als fünf Prozentpunkte pro Jahr übersteigen; […] 15. er sich nach Eintritt des Verzugs zur Zahlung von
  Betreibungs- oder Einbringungskosten verpflichtet, sofern diese Kosten in der Vereinbarung nicht gesondert
  und aufgeschlüsselt ausgewiesen sind oder soweit diese Kosten zur zweckentsprechenden Betreibung oder
  Einbringung der Forderung nicht notwendig waren.“
* **§ 6 Abs 2 KSchG:** „Sofern der Unternehmer nicht beweist, daß sie im einzelnen ausgehandelt worden sind,
  gilt das gleiche auch für Vertragsbestimmungen, nach denen 1. der Unternehmer ohne sachliche
  Rechtfertigung vom Vertrag zurücktreten kann; […] 3. der Unternehmer eine von ihm zu erbringende Leistung
  einseitig ändern oder von ihr abweichen kann, es sei denn, die Änderung beziehungsweise Abweichung ist dem
  Verbraucher zumutbar, besonders weil sie geringfügig und sachlich gerechtfertigt ist; 4. dem Unternehmer
  auf sein Verlangen für seine innerhalb von zwei Monaten nach der Vertragsschließung zu erbringende
  Leistung ein höheres als das ursprünglich bestimmte Entgelt zusteht, es sei denn, es handelt sich um ein
  Dauerschuldverhältnis, das darauf angelegt ist, dass die Leistung des Unternehmers nicht innerhalb von zwei
  Monaten nach der Vertragsschließung vollständig zu erbringen ist; […] 7. ein Rechtsstreit zwischen dem
  Unternehmer und dem Verbraucher durch einen oder mehrere Schiedsrichter entschieden werden soll.“
* **§ 6 Abs 3 KSchG:** „Eine in Allgemeinen Geschäftsbedingungen oder Vertragsformblättern enthaltene
  Vertragsbestimmung ist unwirksam, wenn sie unklar oder unverständlich abgefaßt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §6" --gericht Justiz` (249 Treffer, 10 gesichtet, Rechtssätze mit Text
gelesen).
* **OGH RS0110647** (`ECLI:AT:OGH0002:1998:RS0110647`, zu § 6 Abs 1 Z 1): „Die übermäßig lange Bindung an
  eine Vereinsmitgliedschaft ist sittenwidrig und widerspricht im Verhältnis zu Verbrauchern im besonderen
  § 6 Abs 1 Z 1 KSchG.“ Die Frage, was „unangemessen lang“ ist, bleibt Parameter.
* Die zahlreichen Rechtssätze zur Transparenzkontrolle (Abs 3, etwa RS0115217, RS0115219) und zur
  Entgeltänderung (Abs 1 Z 5, RS0016590) wurden nicht im Wortlaut ausgewertet; das Modell übernimmt aus ihnen
  nichts. Eine Auswertung ist offen.

## Befunde

* **Abs 1 gilt „jedenfalls“, unabhängig vom Aushandeln (`abs1_unabhaengig_vom_aushandeln`):** Ob die
  Klausel im Einzelnen ausgehandelt wurde, ändert beim Katalog des Abs 1 nichts; nur bei Abs 2 muss der
  Unternehmer das Aushandeln beweisen (`abs2_ausgehandelt_rettet`). Das Modell kennt den Beweis nur als
  Ja/Nein (`ausgehandelt`).
* **Personenschäden sind nie ausschließbar (`personenschaden_nie_ausschliessbar`)**, sonstige Schäden nur bei
  leichter Fahrlässigkeit (`sonstiger_schaden_nur_leicht_ausschliessbar`). Der Katalog betrifft nur diese Ziffer,
  nicht § 6 Abs 2 Z 5 (Sachen in Bearbeitung).
* **Verzugszinsen: Grenze fünf Prozentpunkte über dem Vertragszins (`verzugszinsen_grenze`,
  `verzugszinsen_monoton`).** Wer mehr Verzugszinsen verlangt, wird nie von unzulässig auf zulässig befördert.
  Zinssätze stehen in Basispunkten (500 = fünf Prozentpunkte).
* **Entgeltänderung nur mit allen drei Bedingungen (`entgeltaenderung_nur_mit_allen_drei`):** Senkung
  vorgesehen, Umstände umschrieben und gerechtfertigt, Eintritt nicht vom Willen des Unternehmers abhängig.
* **Die Zweimonatsregel (Abs 2 Z 4) greift nur bei Leistungen binnen zwei Monaten
  (`zweimonatsregel_nicht_bei_dauerschuld`).**
* **Schiedsklausel unverbindlich, sofern nicht ausgehandelt (`schiedsklausel_nur_ausgehandelt`).**
* **Kein Freibrief:** Der Befund `keinTatbestandKSchG6` heißt nur, dass § 6 in den modellierten Ziffern
  nicht greift. § 879 ABGB, die nicht modellierten Ziffern und das FAGG bleiben offen.

## Nicht modelliert

* Die übrigen Ziffern: Abs 1 Z 2, 3, 6, 8, 10, 11, 12, 14 und Abs 2 Z 2, 5, 6 (§ 6 Abs 2 Z 6 mit § 908 ABGB).
* Die Unbestimmtheit von „unangemessen lang“, „sachlich gerechtfertigt“, „zumutbar“, „geringfügig“:
  Parameter. Ebenso, wann eine Klausel „unklar oder unverständlich“ ist (Abs 3) und wie sie dann auszulegen ist.
* Teilunwirksamkeit und geltungserhaltende Reduktion; § 879 ABGB als Maßstab im Übrigen (Verbandsklage,
  § 28 KSchG).
* Bei Z 15 wird soweit die Kosten nicht notwendig waren als Ja/Nein behandelt statt als Betragsgrenze.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.Klauseln

/-! ## Die Klauseln -/

/-- Art des Schadens (§ 6 Abs 1 Z 9). -/
inductive Schadensart where
  | personenschaden
  | sonstigerSchaden
  deriving DecidableEq, Repr

/-- Grad des Verschuldens (§ 6 Abs 1 Z 9). -/
inductive Verschulden where
  | leichtFahrlaessig
  /-- Vorsatz oder grobe Fahrlässigkeit (auch von Personen, für die der Unternehmer einzustehen hat). -/
  | grobOderVorsatz
  deriving DecidableEq, Repr

/-- Klauseln, die § 6 KSchG im Einzelnen regelt, jeweils mit den Merkmalen, auf die es ankommt. -/
inductive Klausel where
  /-- Abs 1 Z 1: Bindungs- oder Annahmefrist. -/
  | bindungsfrist (angemessenUndBestimmt : Bool)
  /-- Abs 1 Z 4: Form oder Zugang für Erklärungen des Verbrauchers. -/
  | formerfordernis (strengerAlsSchriftform : Bool)
  /-- Abs 1 Z 5: Entgeltänderungsklausel (Erhöhung auf Verlangen des Unternehmers). -/
  | entgeltaenderung (senkungVorgesehen umschriebenUndGerechtfertigt unabhaengigVomWillen : Bool)
  /-- Abs 1 Z 7: Ausschluss oder Einschränkung eines gesetzlichen Zurückbehaltungsrechts. -/
  | zurueckbehaltungBeschraenkt
  /-- Abs 1 Z 9: Haftungsausschluss oder -beschränkung. -/
  | haftungsausschluss (art : Schadensart) (verschulden : Verschulden)
  /-- Abs 1 Z 13: Verzugszinsen und Zinssatz bei vertragsgemäßer Zahlung, je in Basispunkten pro Jahr. -/
  | verzugszinsen (vertragszinsBp verzugszinsBp : Nat)
  /-- Abs 1 Z 15: Betreibungs- und Einbringungskosten nach Verzug. -/
  | betreibungskosten (gesondertAufgeschluesselt notwendig : Bool)
  /-- Abs 2 Z 1: Rücktritt des Unternehmers. -/
  | ruecktrittDesUnternehmers (sachlichGerechtfertigt : Bool)
  /-- Abs 2 Z 3: Einseitige Leistungsänderung durch den Unternehmer. -/
  | leistungsaenderung (zumutbar : Bool)
  /-- Abs 2 Z 4: Entgelterhöhung für Leistungen binnen zwei Monaten nach Vertragsschluss;
      `aufLaengereDauerAngelegt`: Dauerschuldverhältnis, das nicht binnen zwei Monaten vollständig
      zu erfüllen ist. -/
  | entgeltInZweiMonaten (aufLaengereDauerAngelegt : Bool)
  /-- Abs 2 Z 7: Entscheidung durch Schiedsrichter. -/
  | schiedsklausel
  /-- Jede andere Klausel (nicht von den modellierten Ziffern erfasst). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Tatbestand des Katalogs in Abs 1 („jedenfalls nicht verbindlich“). -/
def abs1Tatbestand : Klausel → Bool
  | .bindungsfrist angemessen => !angemessen
  | .formerfordernis strenger => strenger
  | .entgeltaenderung senkung umschrieben unabhaengig => !(senkung && umschrieben && unabhaengig)
  | .zurueckbehaltungBeschraenkt => true
  | .haftungsausschluss .personenschaden _ => true
  | .haftungsausschluss .sonstigerSchaden .grobOderVorsatz => true
  | .haftungsausschluss .sonstigerSchaden .leichtFahrlaessig => false
  | .verzugszinsen vertrag verzug => decide (vertrag + 500 < verzug)
  | .betreibungskosten gesondert notwendig => !(gesondert && notwendig)
  | _ => false

/-- Tatbestand des Katalogs in Abs 2 (unverbindlich, sofern nicht im Einzelnen ausgehandelt). -/
def abs2Tatbestand : Klausel → Bool
  | .ruecktrittDesUnternehmers gerechtfertigt => !gerechtfertigt
  | .leistungsaenderung zumutbar => !zumutbar
  | .entgeltInZweiMonaten laenger => !laenger
  | .schiedsklausel => true
  | _ => false

/-- Rahmen, in dem die Klausel steht. -/
structure Rahmen where
  /-- Verbrauchergeschäft im Sinn des § 1 (siehe `Geltungsbereich.verbrauchergeschaeft`). -/
  verbrauchergeschaeft : Bool
  /-- Abs 2: Die Klausel wurde im Einzelnen ausgehandelt (Beweis beim Unternehmer). -/
  ausgehandelt : Bool := false
  /-- Abs 3: Die Klausel steht in Allgemeinen Geschäftsbedingungen oder einem Vertragsformblatt. -/
  agbOderFormblatt : Bool := false
  /-- Abs 3: Die Klausel ist unklar oder unverständlich abgefasst. -/
  unklar : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 6. `keinTatbestandKSchG6` ist ausdrücklich nicht „zulässig“. -/
inductive Befund where
  /-- Kein Verbrauchergeschäft: § 6 gilt nicht. -/
  | keinVerbrauchergeschaeft
  /-- Abs 1: für den Verbraucher jedenfalls nicht verbindlich. -/
  | unverbindlichAbs1
  /-- Abs 2: nicht verbindlich, weil nicht im Einzelnen ausgehandelt. -/
  | unverbindlichAbs2
  /-- Abs 3: unwirksam, weil unklar oder unverständlich. -/
  | unwirksamAbs3
  /-- § 6 greift nicht; Prüfung nach § 879 ABGB und anderen Normen bleibt offen. -/
  | keinTatbestandKSchG6
  deriving DecidableEq, Repr

/-- Prüfung einer Klausel nach § 6 Abs 1, 2 und 3 in dieser Reihenfolge. -/
def befund (k : Klausel) (r : Rahmen) : Befund :=
  if !r.verbrauchergeschaeft then .keinVerbrauchergeschaeft
  else if abs1Tatbestand k then .unverbindlichAbs1
  else if abs2Tatbestand k && !r.ausgehandelt then .unverbindlichAbs2
  else if r.agbOderFormblatt && r.unklar then .unwirksamAbs3
  else .keinTatbestandKSchG6

/-- Rahmen aus den Parteien (Anschluss an `Geltungsbereich`). -/
def rahmenAusParteien (a b : Geltungsbereich.Partei) (arbeitsvertrag : Bool) : Rahmen :=
  { verbrauchergeschaeft := Geltungsbereich.verbrauchergeschaeft a b arbeitsvertrag }

/-! ## Sätze -/

/-- Kein Verbrauchergeschäft, kein Befund nach § 6. -/
theorem kein_verbrauchergeschaeft_kein_befund (k : Klausel) (r : Rahmen)
    (h : r.verbrauchergeschaeft = false) : befund k r = .keinVerbrauchergeschaeft := by
  simp [befund, h]

/-- Abs 1 gilt unabhängig vom Aushandeln. -/
theorem abs1_unabhaengig_vom_aushandeln (k : Klausel) (r : Rahmen) (b : Bool)
    (hv : r.verbrauchergeschaeft = true) (h : abs1Tatbestand k = true) :
    befund k { r with ausgehandelt := b } = .unverbindlichAbs1 := by
  simp [befund, hv, h]

/-- Abs 2: Wird das Aushandeln bewiesen und liegt keine Abs-1-Klausel und keine Unklarheit vor, so greift §
    6 nicht. -/
theorem abs2_ausgehandelt_rettet (k : Klausel) (r : Rahmen) (hv : r.verbrauchergeschaeft = true)
    (h1 : abs1Tatbestand k = false) (hu : r.unklar = false) (ha : r.ausgehandelt = true) :
    befund k r = .keinTatbestandKSchG6 := by
  simp [befund, hv, h1, ha, hu]

/-- Abs 1 Z 9: Die Haftung für Personenschäden ist nie ausschließbar, gleich bei welchem Verschulden. -/
theorem personenschaden_nie_ausschliessbar (v : Verschulden) :
    abs1Tatbestand (.haftungsausschluss .personenschaden v) = true := by
  cases v <;> rfl

/-- Abs 1 Z 9: Sonstige Schäden sind nur bei leichter Fahrlässigkeit ausschließbar. -/
theorem sonstiger_schaden_nur_leicht_ausschliessbar (v : Verschulden) :
    abs1Tatbestand (.haftungsausschluss .sonstigerSchaden v) = false ↔ v = .leichtFahrlaessig := by
  cases v <;> simp [abs1Tatbestand]

/-- Abs 1 Z 13: Zulässig sind Verzugszinsen bis fünf Prozentpunkte über dem Vertragszins. -/
theorem verzugszinsen_grenze (vertrag verzug : Nat) :
    abs1Tatbestand (.verzugszinsen vertrag verzug) = false ↔ verzug ≤ vertrag + 500 := by
  simp [abs1Tatbestand]

/-- Wer höhere Verzugszinsen vereinbart, wird nie von unzulässig auf zulässig befördert. -/
theorem verzugszinsen_monoton (vertrag v v' : Nat) (hv : v ≤ v')
    (h : abs1Tatbestand (.verzugszinsen vertrag v) = true) :
    abs1Tatbestand (.verzugszinsen vertrag v') = true := by
  simp only [abs1Tatbestand, decide_eq_true_eq] at *
  omega

/-- Abs 1 Z 5: Eine Entgeltänderungsklausel besteht nur mit allen drei Bedingungen. -/
theorem entgeltaenderung_nur_mit_allen_drei (a b c : Bool) :
    abs1Tatbestand (.entgeltaenderung a b c) = false ↔ (a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> simp [abs1Tatbestand]

/-- Abs 2 Z 4: Die Zweimonatsregel trifft Dauerschuldverhältnisse, die auf längere Dauer angelegt sind,
    nicht. -/
theorem zweimonatsregel_nicht_bei_dauerschuld :
    abs2Tatbestand (.entgeltInZweiMonaten true) = false ∧
    abs2Tatbestand (.entgeltInZweiMonaten false) = true := ⟨rfl, rfl⟩

/-- Abs 2 Z 7: Eine Schiedsklausel ist im Verbrauchergeschäft nur verbindlich, wenn sie im Einzelnen
    ausgehandelt wurde und nicht unklar ist. -/
theorem schiedsklausel_nur_ausgehandelt (r : Rahmen) (hv : r.verbrauchergeschaeft = true)
    (hu : r.unklar = false) :
    befund .schiedsklausel r = .keinTatbestandKSchG6 ↔ r.ausgehandelt = true := by
  cases ha : r.ausgehandelt <;> simp [befund, abs1Tatbestand, abs2Tatbestand, hv, ha, hu]

/-! ## Nicht-Leerheit: Beispiele für jeden Ausgang -/

/-- Küchenstudio gegenüber Privatperson: Verbrauchergeschäft, AGB. -/
def vg : Rahmen := { verbrauchergeschaeft := true, agbOderFormblatt := true }

example : befund (.verzugszinsen 800 1400) vg = .unverbindlichAbs1 := by decide
example : befund (.verzugszinsen 800 1300) vg = .keinTatbestandKSchG6 := by decide
example : befund .schiedsklausel vg = .unverbindlichAbs2 := by decide
example : befund .schiedsklausel { vg with ausgehandelt := true } = .keinTatbestandKSchG6 := by decide
example : befund .sonstige { vg with unklar := true } = .unwirksamAbs3 := by decide
example : befund .sonstige { vg with unklar := true, agbOderFormblatt := false } = .keinTatbestandKSchG6 := by
  decide
example : befund .sonstige { vg with verbrauchergeschaeft := false } = .keinVerbrauchergeschaeft := by decide
example : befund (.haftungsausschluss .personenschaden .leichtFahrlaessig) vg = .unverbindlichAbs1 := by decide
example : befund (.haftungsausschluss .sonstigerSchaden .leichtFahrlaessig) vg = .keinTatbestandKSchG6 := by
  decide
example : befund (.haftungsausschluss .sonstigerSchaden .grobOderVorsatz) vg = .unverbindlichAbs1 := by decide
example : befund (.entgeltaenderung true true true) vg = .keinTatbestandKSchG6 := by decide
example : befund (.entgeltaenderung false true true) vg = .unverbindlichAbs1 := by decide
example : befund (.bindungsfrist true) vg = .keinTatbestandKSchG6 := by decide
example : befund (.bindungsfrist false) vg = .unverbindlichAbs1 := by decide
example : befund (.formerfordernis true) vg = .unverbindlichAbs1 := by decide
example : befund (.formerfordernis false) vg = .keinTatbestandKSchG6 := by decide
example : befund .zurueckbehaltungBeschraenkt vg = .unverbindlichAbs1 := by decide
example : befund (.betreibungskosten true true) vg = .keinTatbestandKSchG6 := by decide
example : befund (.betreibungskosten false true) vg = .unverbindlichAbs1 := by decide
example : befund (.ruecktrittDesUnternehmers false) vg = .unverbindlichAbs2 := by decide
example : befund (.ruecktrittDesUnternehmers true) vg = .keinTatbestandKSchG6 := by decide
example : befund (.leistungsaenderung false) vg = .unverbindlichAbs2 := by decide
example : befund (.leistungsaenderung true) vg = .keinTatbestandKSchG6 := by decide
example : befund (.entgeltInZweiMonaten false) vg = .unverbindlichAbs2 := by decide
example : befund (.entgeltInZweiMonaten true) vg = .keinTatbestandKSchG6 := by decide
example : (rahmenAusParteien Geltungsbereich.kuechenstudio Geltungsbereich.privatperson false).verbrauchergeschaeft
    = true := by decide
example : (rahmenAusParteien Geltungsbereich.kuechenstudio Geltungsbereich.kuechenstudio false).verbrauchergeschaeft
    = false := by decide

end AustrianLawLean.KSchG.Klauseln
