/-!
# Kärntner Wohnbauförderungsgesetz 2017 (K-WBFG 2017): begünstigte Personen, Einkommensgrenze, Nutzfläche (§§ 5 Z 21 und 22, 5a, 15 Abs 3, 22 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, Kärntner Wohnbauförderungsgesetz 2017 - K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom
14. Dezember 2026. Die Dokumentnummern der zitierten Bestimmungen: § 5 (`LKT40019910`), § 5a (`LKT40016129`), § 14
(`LKT40011834`), § 15 (`LKT40017392`), § 22 (`LKT40011842`), § 25 (`LKT40017394`). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 5 Z 21 (`LKT40019910`, Auszug):** „als begünstigte Person: jede natürliche Person, wenn sie a) volljährig ist, wobei von
  dieser Voraussetzung in begründeten Ausnahmefällen abgesehen werden kann, […] b) einen Bedarf an dem geförderten Wohnraum
  nachweisen kann, […] c) die erweisliche oder aus den Umständen hervorgehende Absicht hat, ausschließlich das geförderte Objekt
  zur Befriedigung ihres dringenden, ganzjährig gegebenen Wohnbedürfnisses regelmäßig und als Hauptwohnsitz zu nutzen; […] d) sich
  verpflichtet, ihre Rechte an der Wohnung, die sie bisher zur Befriedigung ihres Wohnbedürfnisses regelmäßig verwendet hat,
  binnen einem halben Jahr nach Bezug der geförderten Wohnung aufzugeben; […] e) über ein Jahreseinkommen (Familieneinkommen)
  verfügt, das das höchstzulässige Jahreseinkommen gemäß Z 22 nicht übersteigt und f) österreichischer Staatsbürger oder gemäß
  Z 16 einem solchen gleichgestellt ist.“
* **§ 5 Z 22 (`LKT40019910`):** „als höchstzulässiges Jahreseinkommen (Familieneinkommen) iSd Z 21 lit. e: bei einer
  Haushaltsgröße von 1 Person 48.000,- Euro, 2 Personen 74.000,- Euro, für jede weitere Person jeweils 7.000,- Euro zusätzlich;
  Die Beträge vermindern oder erhöhen sich entsprechend den Änderungen des von der Statistik Austria verlautbarten
  Verbraucherpreisindex […]. Die sich so ergebende Höhe der Beträge nach Z 1 ist jeweils auf volle 1000,- Euro aufzurunden.“
* **§ 5a Abs 1 (`LKT40016129`, Auszug):** „Wird in Fällen 1. der Förderung der Errichtung von Eigentum (II. Abschnitt), 2. der
  Förderung des Ersterwerbs von Wohnraum (IV. Abschnitt) oder 3. der Förderung der Sanierung […] jedoch ausschließlich im Bereich
  des § 25 Abs. 2 Z 8, die in § 5 Z 22 festgelegte höchstzulässige Jahreseinkommensgrenze geringfügig überschritten, so stellt dies
  keinen Versagungsgrund für die Förderung dar. Als geringfügig gilt dabei eine maximale Überschreitung von 30 %.“
* **§ 5a Abs 3 (`LKT40016129`):** „Wird die höchstzulässige Jahreseinkommensgrenze um bis zu 1. 10 % überschritten, so ist die
  Förderung um 25 % zu kürzen. 2. 20 % überschritten, so ist die Förderung um 50 % zu kürzen. 3. 30 % überschritten, so ist die
  Förderung um 75 % zu kürzen.“
* **§ 14 Abs 1 bis 3 (`LKT40011834`, Auszug):** Förderung der Errichtung von Wohnungen und Wohnräumen im Eigentum, begünstigten
  Personen, für Eigenheime, Gruppenwohnbau und Aufbauten; „[…] darf begünstigten Personen zur Befriedigung ihres dringenden
  Wohnbedürfnisses für maximal zwei Wohnungen […] gewährt werden“ (Abs 2). „Der Förderungswerber muss Eigentümer (Miteigentümer)
  der Bauliegenschaft sein.“ (Abs 3)
* **§ 15 Abs 3 (`LKT40017392`):** „Die förderbare Nutzfläche beträgt bei einer Haushaltsgröße von einer Person 50 m², zwei
  Personen 65 m², drei Personen 75 m 2 , vier Personen 90 m², fünf Personen 105 m², sechs Personen 115 m², mehr als 6 Personen
  125 m 2 .“
* **§ 22 Abs 1 Z 5 und Z 12 (`LKT40011842`, Auszug):** Ersterwerb von Eigenheimen, Gruppenwohnbau oder Eigentumswohnungen nur,
  wenn „die Nutzfläche jeder Wohnung 130 m², bei mehr als fünf im gemeinsamen Haushalt lebenden Personen 150 m² nicht
  übersteigt“ (Z 5), und „die förderbare Nutzfläche § 15 Abs. 3 entspricht“ (Z 12).

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur --suchworte "K-WBFG"` beim `Vwgh` (kein Treffer) und `--suchworte
"Wohnbauförderungsgesetz 2017" --anzahl 50` beim `Lvwg` (30 Treffer, keiner mit einer Norm des K-WBFG 2017 unter den Normen
angegeben). Es gibt deshalb hier keinen Rechtsprechungssatz zu den modellierten Bestimmungen.

## Befunde

* **Die Einkommensgrenze wächst mit der Haushaltsgröße** (`grenze_monoton`, `grenze_werte`): 48 000 Euro für eine Person,
  74 000 Euro für zwei, danach je Person 7 000 Euro mehr. Die Funktion ist monoton in der Personenzahl.
* **Die Grenze ist scharf auf den Cent** (`einkommen_grenze_scharf`): Bei einer Person sind 48 000,00 Euro noch zulässig, 48 000,01
  Euro nicht mehr (§ 5 Z 21 lit e, Z 22).
* **§ 5a verwandelt eine kleine Überschreitung in eine Kürzung, nicht in eine Versagung** (`kuerzung_grenzen`,
  `ueber_30_prozent_versagt`): Bis 10 % Überschreitung 25 % Kürzung, bis 20 % 50 %, bis 30 % 75 %, darüber versagt. Die
  Grenzen liegen beidseitig genau bei 10, 20 und 30 %. Die Versagung über 30 % ist ein allgemeiner Satz über alle Einkommen.
* **Staatsbürgerschaft und Gleichstellung sind eine feststehende Voraussetzung** (`ohne_staatsbuerger_versagt`): Fehlt sie, ist
  das Ergebnis `versagt`, auch bei einem Einkommen weit unter der Grenze.
* **Die Nutzfläche der Förderung hängt an derselben Haushaltsgröße wie die Einkommensgrenze** (`nutzflaeche_grenzen`,
  `ersterwerb_6_personen`): Bei einer Person sind 50 m² die förderbare Fläche (§ 15 Abs 3), beim Ersterwerb sind 130 m² die
  Obergrenze, bei mehr als fünf Personen 150 m².

## Lesarten

* **Lesart: Die Voraussetzungen des § 5 Z 21 lit a bis f gelten zusammen.** Die Aufzählung ist im Gesetz mit „wenn sie“ eingeleitet
  und als Ganzes gelesen: Jede Voraussetzung muss erfüllt sein. Das Modell verlangt alle; eine andere Lesart würde die Person
  begünstigen, sobald eine erfüllt ist, und ist nicht gemeint.
* **Lesart: Das Einkommen ist „auf den Cent“ genau.** Die Beträge sind in ganzen Euro angegeben und nach Z 22 Satz 3 aufzurunden.
  Das Modell rechnet in Cent. Die Anpassung nach dem Verbraucherpreisindex (Z 22 Satz 2) ist nicht modelliert, die Beträge
  sind die des Gesetzestextes vom 14. 12. 2026. Ob eine Verordnung die Beträge inzwischen angepasst hat, ist nicht geprüft.
* **Lesart: Die Haushaltsgröße ist mindestens 1.** Eine Haushaltsgröße 0 ist im Gesetz nicht vorgesehen; das Modell behandelt sie
  wie eine Person (Grenze 48 000 Euro, Nutzfläche 50 m²), ohne Gewähr.

## Nicht modelliert

* § 5a für die Sanierung (Abschnitt VI) nur „ausschließlich im Bereich des § 25 Abs. 2 Z 8“: Ob die Einschränkung nur die
  Sanierung nach Z 3 oder die ganze Aufzählung betrifft, ist aus dem Wortlaut nicht sicher; das Modell wendet § 5a nur auf
  Eigentum und Ersterwerb an und lässt die Sanierung offen.
* § 14 Abs 1 Z 2 und 3 (Gruppenwohnbau, Aufbauten), § 14 Abs 2 (zweite Wohnung für nahestehende Personen): nicht modelliert.
* § 22 Abs 1 Z 12 (die förderbare Nutzfläche „entspricht“ § 15 Abs 3): nicht modelliert, der Wortlaut lässt die Bedeutung offen.
* § 15 Abs 1 (Förderung unabhängig von der Nutzfläche der Wohnung) ist als Nicht-Begrenzung zu lesen und nicht gesondert geprüft.
* § 22 Abs 1 Z 2, 3, 6 bis 11 (Eigentümer der Liegenschaft, Baubewilligung, Verkäufer, Kaufpreis, Kaufvertrag): nicht modelliert.
* § 22 Abs 2 (Zusage der grundsätzlichen Förderungsbereitschaft bei Wohnhäusern mit mehr als zwei Wohnungen): nicht modelliert.
* § 5 Z 1 bis 20 (Begriffe Wohnraum, Wohnung, Gesamtbaukosten, Nutzfläche): nicht modelliert; die Nutzfläche ist eine Zahl
  in m² im Modell.
* Verordnungsanpassung der Beträge nach § 5 Z 22 Satz 2 (Verbraucherpreisindex): nicht berechnet; die Beträge sind die des
  Gesetzestextes vom 14. 12. 2026.
* Die Richtlinien nach § 15 Abs 6 und § 22 Abs 3 (Förderhöhe, Annuitätenzuschüsse, Kaufpreis je m²): nicht modelliert.

## Modell

Wer die Voraussetzungen erfüllt, ist in diesem Modell begünstigt. Alle Angaben stehen als Pflichtfelder in `Person`; es gibt
keine Voreinstellung.

-/

namespace AustrianLawLean.KtnWBFG.Foerderungswerber

/-- Eine natürliche Person, die eine Förderung beantragt. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung.
    `haushalt` ist die Zahl der im gemeinsamen Haushalt lebenden Personen (ab 1), `einkommenCent` das Familieneinkommen in Cent. -/
structure Person where
  /-- § 5 Z 21 lit a: volljährig, oder ein begründeter Ausnahmefall. -/
  volljaehrigOderAusnahme : Bool
  /-- § 5 Z 21 lit b: Bedarf an dem geförderten Wohnraum ist nachgewiesen. -/
  bedarf : Bool
  /-- § 5 Z 21 lit c: Absicht der Nutzung als Hauptwohnsitz zur Befriedigung des dringenden Wohnbedürfnisses. -/
  hauptwohnsitzAbsicht : Bool
  /-- § 5 Z 21 lit d: Verpflichtung, die bisherige Wohnung binnen eines halben Jahres aufzugeben. -/
  altwohnungAufgabe : Bool
  /-- § 5 Z 21 lit f: österreichischer Staatsbürger oder gleichgestellt (Z 16). -/
  staatsbuergerOderGleichgestellt : Bool
  /-- Haushaltsgröße (Personen im gemeinsamen Haushalt, ab 1). -/
  haushalt : Nat
  /-- Jahreseinkommen (Familieneinkommen) in Cent. -/
  einkommenCent : Nat
  deriving Repr

/-- Förderart, für die § 5a gilt (Abschnitt II Eigentum und Abschnitt IV Ersterwerb; die Sanierung ist nicht modelliert). -/
inductive Foerderart where
  /-- Abschnitt II: Errichtung von Eigentum (§ 14). -/
  | eigentum
  /-- Abschnitt IV: Ersterwerb von Wohnraum (§ 22). -/
  | ersterwerb
  deriving DecidableEq, Repr

/-- Ergebnis für die Förderung nach § 5a. -/
inductive Ausgang where
  /-- Versagt: nicht begünstigt, oder die Einkommensgrenze ist um mehr als 30 % überschritten (§ 5a Abs 1 Satz 2). -/
  | versagt
  /-- Gefördert mit der Kürzung um so viele Prozent (§ 5a Abs 3; 0 heißt: keine Kürzung). -/
  | gefoerdert (kuerzungProzent : Nat)
  deriving DecidableEq, Repr

/-- § 5 Z 22, Haushalt von einer Person 4 800 000 Cent (48 000 Euro); zwei Personen 7 400 000 Cent (74 000 Euro); für jede weitere
    Person je 700 000 Cent (7 000 Euro) zusätzlich. Die Haushaltsgröße 0 wird wie 1 behandelt (Lesart). -/
def hoechstEinkommenCent (n : Nat) : Nat :=
  if n ≤ 1 then 4800000 else 7400000 + 700000 * (n - 2)

/-- § 15 Abs 3: förderbare Nutzfläche in m² nach der Haushaltsgröße (ab 1, mehr als sechs Personen: 125 m²). -/
def foerderbareNutzflaecheM2 (n : Nat) : Nat :=
  if n ≤ 1 then 50
  else if n = 2 then 65
  else if n = 3 then 75
  else if n = 4 then 90
  else if n = 5 then 105
  else if n = 6 then 115
  else 125

/-- § 22 Abs 1 Z 5: Obergrenze der Nutzfläche beim Ersterwerb, 130 m², bei mehr als fünf Personen 150 m². -/
def ersterwerbNutzflaecheGrenzeM2 (n : Nat) : Nat :=
  if 5 < n then 150 else 130

/-- § 5 Z 21 lit a bis f, zusammen gelesen (Lesart): alle Voraussetzungen außer dem Einkommen. -/
def allesAusserEinkommen (p : Person) : Bool :=
  p.volljaehrigOderAusnahme && p.bedarf && p.hauptwohnsitzAbsicht && p.altwohnungAufgabe &&
    p.staatsbuergerOderGleichgestellt

/-- § 5a Abs 1 und 3: prozentuale Kürzung nach der Überschreitung der Einkommensgrenze. `none` heißt: mehr als 30 % über der
    Grenze, versagt. Die Grenzen sind ganzzahlig gerechnet: `einkommen * 100 ≤ grenze * 110` ist „bis 10 % überschritten“. -/
def kuerzungProzent (grenze einkommen : Nat) : Option Nat :=
  if einkommen ≤ grenze then some 0
  else if einkommen * 100 ≤ grenze * 110 then some 25
  else if einkommen * 100 ≤ grenze * 120 then some 50
  else if einkommen * 100 ≤ grenze * 130 then some 75
  else none

/-- Ausgang für Eigentum oder Ersterwerb: zuerst die feststehenden Voraussetzungen (Z 21 lit a bis d und f), dann die
    Einkommensgrenze nach § 5a. Fehlt eine Voraussetzung, ist das Ergebnis `versagt`, unabhängig vom Einkommen. -/
def ausgang (_art : Foerderart) (p : Person) : Ausgang :=
  if allesAusserEinkommen p = false then .versagt
  else
    match kuerzungProzent (hoechstEinkommenCent p.haushalt) p.einkommenCent with
    | none => .versagt
    | some k => .gefoerdert k

/-! ## Beispiele (Nicht-Leerheit, beide Seiten jeder Grenze) -/

/-- Eine alleinstehende volljährige Staatsbürgerin, die die Wohnung selbst nutzt und die alte Wohnung aufgibt, mit 48 000 Euro. -/
def beispielPerson : Person :=
  { volljaehrigOderAusnahme := true, bedarf := true, hauptwohnsitzAbsicht := true, altwohnungAufgabe := true,
    staatsbuergerOderGleichgestellt := true, haushalt := 1, einkommenCent := 4800000 }

/-- Wie `beispielPerson`, aber mit 48 000,01 Euro: die Grenze um einen Cent überschritten, § 5a Abs 3 Z 1. -/
def beispielPersonCentUeber : Person :=
  { beispielPerson with einkommenCent := 4800001 }

/-- Eine Person mit 10 % Überschreitung (genau 52 800 Euro, 5 280 000 Cent). -/
def beispielZehnProzent : Person :=
  { beispielPerson with einkommenCent := 5280000 }

/-- Eine Person mit 5 760 001 Cent: knapp über 20 % Überschreitung, also Kürzung um 75 %. -/
def beispielZwanzigProzentPlus : Person :=
  { beispielPerson with einkommenCent := 5760001 }

/-- 30 % über der Grenze, exakt: 6 240 000 Cent. -/
def beispielDreissigProzent : Person :=
  { beispielPerson with einkommenCent := 6240000 }

/-- 30 % plus ein Cent: versagt. -/
def beispielDreissigProzentPlus : Person :=
  { beispielPerson with einkommenCent := 6240001 }

/-- Kein Staatsbürger und nicht gleichgestellt, Einkommen weit unter der Grenze. -/
def beispielOhneStaatsbuerger : Person :=
  { beispielPerson with staatsbuergerOderGleichgestellt := false, einkommenCent := 1000000 }

/-- Zwei Personen im Haushalt: die Grenze liegt bei 74 000 Euro. -/
def beispielZweiPersonen : Person :=
  { beispielPerson with haushalt := 2, einkommenCent := 7400000 }

/-! ## Sätze -/

/-- Die Grenzen der Haushaltsgröße (Z 22): 48 000, 74 000 und 81 000 Euro, in Cent. -/
theorem grenze_werte :
    hoechstEinkommenCent 1 = 4800000 ∧ hoechstEinkommenCent 2 = 7400000 ∧ hoechstEinkommenCent 3 = 8100000 ∧
      hoechstEinkommenCent 6 = 10200000 := by
  decide

/-- Monotonie der Einkommensgrenze: mehr Personen im Haushalt heißt nie eine niedrigere Grenze, für jedes Paar `n ≤ m`. -/
theorem grenze_monoton (n m : Nat) (hnm : n ≤ m) :
    hoechstEinkommenCent n ≤ hoechstEinkommenCent m := by
  unfold hoechstEinkommenCent
  split <;> split <;> omega

/-- Die Einkommensgrenze ist scharf auf den Cent: bei einer Person zulässig bis 48 000,00 Euro, nicht mehr ab 48 000,01 Euro. -/
theorem einkommen_grenze_scharf :
    kuerzungProzent (hoechstEinkommenCent 1) 4800000 = some 0 ∧
      kuerzungProzent (hoechstEinkommenCent 1) 4800001 = some 25 := by
  decide

/-- § 5a Abs 3: die Kürzungsstufen liegen beidseitig genau bei 10, 20 und 30 % über der Grenze. -/
theorem kuerzung_grenzen :
    kuerzungProzent 4800000 5280000 = some 25 ∧ kuerzungProzent 4800000 5280001 = some 50 ∧
      kuerzungProzent 4800000 5760000 = some 50 ∧ kuerzungProzent 4800000 5760001 = some 75 ∧
      kuerzungProzent 4800000 6240000 = some 75 ∧ kuerzungProzent 4800000 6240001 = none := by
  decide

/-- § 5a Abs 1 Satz 2: Mehr als 30 % über der Grenze ist keine geringfügige Überschreitung. Das gilt für jede Grenze und jedes
    Einkommen, nicht nur für Beispiele. -/
theorem ueber_30_prozent_versagt (g e : Nat) (h : g * 130 < e * 100) : kuerzungProzent g e = none := by
  unfold kuerzungProzent
  have h1 : ¬ e ≤ g := by
    intro hge
    have : e * 100 ≤ g * 100 := Nat.mul_le_mul_right 100 hge
    omega
  have h2 : ¬ e * 100 ≤ g * 110 := by omega
  have h3 : ¬ e * 100 ≤ g * 120 := by omega
  have h4 : ¬ e * 100 ≤ g * 130 := by omega
  simp [h1, h2, h3, h4]

/-- Feststehende Voraussetzungen gehen der Einkommensgrenze vor: fehlt die Staatsbürgerschaft (lit f), ist das Ergebnis
    `versagt`, auch bei einem Einkommen weit unter der Grenze. -/
theorem ohne_staatsbuerger_versagt (art : Foerderart) (p : Person) (h : p.staatsbuergerOderGleichgestellt = false) :
    ausgang art p = .versagt := by
  unfold ausgang allesAusserEinkommen
  simp [h]

/-- § 15 Abs 3: die förderbare Nutzfläche (Bemessungsgröße, keine Zulässigkeitsgrenze nach § 15 Abs 1): bei einer Person 50 m²,
    bei sechs Personen 115 m², bei sieben 125 m². -/
theorem nutzflaeche_stufen :
    foerderbareNutzflaecheM2 2 = 65 ∧ foerderbareNutzflaecheM2 3 = 75 ∧ foerderbareNutzflaecheM2 4 = 90 ∧
      foerderbareNutzflaecheM2 5 = 105 := by
  decide

theorem nutzflaeche_grenzen :
    foerderbareNutzflaecheM2 1 = 50 ∧ foerderbareNutzflaecheM2 6 = 115 ∧ foerderbareNutzflaecheM2 7 = 125 := by
  decide

/-- Ersterwerb § 22 Abs 1 Z 5: bei fünf Personen gilt 130 m², bei sechs Personen 150 m². -/
theorem ersterwerb_6_personen :
    ersterwerbNutzflaecheGrenzeM2 5 = 130 ∧ ersterwerbNutzflaecheGrenzeM2 6 = 150 := by
  decide

/-- Nicht-Leerheit der Ausgänge: Förderung ohne Kürzung, mit 25 % Kürzung, versagt. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ausgang .eigentum beispielPerson = .gefoerdert 0 ∧
      ausgang .eigentum beispielZehnProzent = .gefoerdert 25 ∧
      ausgang .ersterwerb beispielDreissigProzentPlus = .versagt := by
  decide

-- Beispiel zu `ueber_30_prozent_versagt`: 30 % plus ein Cent ergibt versagt.
example : ausgang .eigentum beispielDreissigProzentPlus = .versagt := by
  decide

-- Beispiel zu `ohne_staatsbuerger_versagt`: derselbe Fall ohne Staatsbürgerschaft ist versagt.
example : ausgang .ersterwerb beispielOhneStaatsbuerger = .versagt := by
  decide

-- Beispiel zu `grenze_monoton`: zwei Personen mit 74 000 Euro bekommen die Förderung, eine Person mit dem gleichen Einkommen nicht.
example : ausgang .eigentum beispielZweiPersonen = .gefoerdert 0 := by
  decide

end AustrianLawLean.KtnWBFG.Foerderungswerber
