import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kärntner Wohnbauförderungsgesetz 2017 (K-WBFG 2017): begünstigte Personen, Einkommensgrenze, Nutzfläche (§§ 5 Z 21 und 22, 5a, 15 Abs 3, 22 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, Kärntner Wohnbauförderungsgesetz 2017 - K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom
14. Dezember 2026. Die Dokumentnummern der zitierten Bestimmungen: § 5 (`LKT40019910`), § 5a (`LKT40016129`), § 14
(`LKT40011834`), § 15 (`LKT40017392`), § 22 (`LKT40011842`), § 25 (`LKT40017394`). Die Kärntner Wohnbauförderungsverordnung 2025
(LGBl. Nr. 77/2025, `LKT40020750`, in Kraft seit 11. Dezember 2025) setzt die Beträge der Z 22 neu fest. Quelle aller Zitate: RIS, CC BY 4.0.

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
* **Kärntner Wohnbauförderungsverordnung 2025, einziger Paragraph (`LKT40020750`, LGBl. Nr. 77/2025):** „Als […] Jahreseinkommen
  (Familieneinkommen) im Sinne des § 5 Z 21 lit. e K-WBFG 2017 gilt bei einer Haushaltsgröße von 1. einer Person 53.000,- Euro,
  2. zwei Personen 82.000,- Euro, 3. für jede weitere Person jeweils 8.000,- Euro zusätzlich.“ Verordnung der Landesregierung vom
  9. Dezember 2025, ‚mit der die Höhe des höchstzulässigen Jahreseinkommen (Familieneinkommen) im Sinne des § 5 Z 21 lit. e K-WBFG 2017
  valorisiert werden‘, gestützt auf § 5 Z 22.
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

## Verordnung zur Indexanpassung (Z 22 Satz 2)

RIS-Abfrage vom 18. 12. 2026 (Landesrecht Kärnten, konsolidiert, Suche nach ‚Wohnbauförderungsverordnung‘ und nach Verbraucherpreisindex und
Jahreseinkommen): eine einzige Verordnung, die Kärntner Wohnbauförderungsverordnung 2025 (LGBl. Nr. 77/2025). Sie ersetzt die Beträge des
Gesetzestextes (48 000, 74 000, je weitere Person 7 000 Euro) durch 53 000, 82 000 und je weitere Person 8 000 Euro. Das Modell rechnet mit
diesen Beträgen (`verordnung2025`, `geltend`); die Grundbeträge des Gesetzestextes stehen als `grundbetraege` und ändern an den Befunden nur
die Zahlen. **Vorbehalt:** Spätere Verordnungen, die der RIS-Abfrage entgehen, wären ein neuer Eintrag `Grenzen`; ob die Verordnung 2025 auch
für Ansuchen davor gilt, ist nicht entschieden (Inkrafttreten 11. 12. 2025).

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur --suchworte "K-WBFG"` beim `Vwgh` (kein Treffer) und `--suchworte
"Wohnbauförderungsgesetz 2017" --anzahl 50` beim `Lvwg` (30 Treffer, keiner mit einer Norm des K-WBFG 2017 unter den Normen
angegeben). Es gibt deshalb hier keinen Rechtsprechungssatz zu den modellierten Bestimmungen.

## Befunde

* **Die Einkommensgrenze wächst mit der Haushaltsgröße** (`grenze_monoton`, `grenze_werte`, `grundbetraege_werte`): Nach der Verordnung
  2025 gelten 53 000 Euro für eine Person, 82 000 Euro für zwei, danach je Person 8 000 Euro mehr (Grundbeträge des Gesetzestextes:
  48 000, 74 000 und 7 000 Euro). Die Funktion ist für jede `Grenzen` mit nicht fallenden Beträgen monoton in der Personenzahl.
* **Die Grenze ist scharf auf den Cent, aber sie ist keine Versagungsgrenze** (`einkommen_grenze_scharf`,
  `einkommen_grenze_scharf_allgemein`): Bei einer Person sind 53 000,00 Euro (Verordnung 2025) noch ohne Kürzung zulässig; ab 53 000,01 Euro ändert sich
  die Rechtsfolge von ‚ungekürzt‘ auf ‚um 25 % gekürzt‘ (§ 5 Z 21 lit e, Z 22, § 5a Abs 1 und 3: die geringfügige Überschreitung ist
  kein Versagungsgrund). Versagt wird erst über 30 % (`ueber_30_prozent_versagt`). Das gilt für Eigentum und Ersterwerb, nicht für die
  Sanierung (nicht modelliert), und im Modell mit den Beträgen der Verordnung 2025 (Stand der RIS-Abfrage 18. 12. 2026; mit den
  Grundbeträgen des Gesetzestextes ergäbe dasselbe Einkommen eine andere Kürzung, `grenzen_unterscheiden_sich`).
* **§ 5a verwandelt eine kleine Überschreitung in eine Kürzung, nicht in eine Versagung** (`kuerzung_grenzen`,
  `ueber_30_prozent_versagt`): Bis 10 % Überschreitung 25 % Kürzung, bis 20 % 50 %, bis 30 % 75 %, darüber versagt. Die
  Grenzen liegen beidseitig genau bei 10, 20 und 30 %. Die Versagung über 30 % ist ein allgemeiner Satz über alle Einkommen.
* **Staatsbürgerschaft und Gleichstellung sind eine feststehende Voraussetzung** (`ohne_staatsbuerger_versagt`): Fehlt sie, ist
  das Ergebnis `versagt`, auch bei einem Einkommen weit unter der Grenze.
* **Persönliche Voraussetzungen sind Wertungen, feststehende Mängel gehen vor** (`persoenliche_wertungen`): Ausnahme zur Volljährigkeit, Nachweis
  des Bedarfs und erweisliche Absicht (§ 5 Z 21 lit a bis c) stehen als `Wertung`; ist eine offen und keine verneint, ist der Ausgang `offen`
  (auch bei eingehaltener Einkommensgrenze), ist eine verneint, `versagt`, und über 30 % Überschreitung wird auch bei offener Wertung versagt.
* **Die Nutzfläche der Förderung hängt an derselben Haushaltsgröße wie die Einkommensgrenze** (`nutzflaeche_grenzen`,
  `ersterwerb_6_personen`): Bei einer Person sind 50 m² die förderbare Fläche (§ 15 Abs 3), beim Ersterwerb sind 130 m² die
  Obergrenze, bei mehr als fünf Personen 150 m².

## Lesarten

* **Lesart: Die Voraussetzungen des § 5 Z 21 lit a bis f gelten zusammen.** Die Aufzählung ist im Gesetz mit „wenn sie“ eingeleitet
  und als Ganzes gelesen: Jede Voraussetzung muss erfüllt sein. Das Modell verlangt alle; eine andere Lesart würde die Person
  begünstigen, sobald eine erfüllt ist, und ist nicht gemeint.
* **Lesart: Das Einkommen ist „auf den Cent“ genau.** Die Beträge sind in ganzen Euro angegeben und nach Z 22 Satz 3 aufzurunden.
  Das Modell rechnet in Cent. Die Anpassung nach dem Verbraucherpreisindex (Z 22 Satz 2) geschieht durch Verordnung; das Modell
  übernimmt die Beträge der Verordnung 2025 als `Grenzen`, es rechnet den Index nicht selbst.
* **Lesart: Die Haushaltsgröße ist mindestens 1.** Eine Haushaltsgröße 0 ist im Gesetz nicht vorgesehen; das Modell behandelt sie
  wie eine Person (Grenze 53 000 Euro, Nutzfläche 50 m²), ohne Gewähr (`haushalt_null_wie_eins`).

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
* Die Ausnahmen zu § 5 Z 21 lit d (Dienstnehmerwohnung, Zustimmung des Landes): hier eine Tatsache (`altwohnungAufgabe`); modelliert in `KtnWBFG.Nutzung.aufgabePflicht`.
* Künftige Verordnungsanpassungen der Beträge nach § 5 Z 22 Satz 2 (Verbraucherpreisindex): nur als neue `Grenzen` einzugeben;
  der Index wird nicht gerechnet.
* Die Richtlinien nach § 15 Abs 6 und § 22 Abs 3 (Förderhöhe, Annuitätenzuschüsse, Kaufpreis je m²): nicht modelliert.

## Modell

Wer die Voraussetzungen erfüllt, ist nicht versagt; über 30 % Überschreitung wird versagt, bis 30 % gekürzt (`ausgang`). Ist eine der
Wertungen zu lit a bis c offen, ist der Ausgang `offen`, sofern nicht ein feststehender Mangel oder die Überschreitung über 30 % versagt.
Alle Angaben stehen als Pflichtfelder in `Person`; es gibt keine Voreinstellung.

-/

-- Modultabelle: §§ 5 Z 21 und 22, 5a, 15 Abs 3, 22 Abs 1 K-WBFG 2017 | `kuerzung_grenzen`, `einkommen_grenze_scharf`, `ueber_30_prozent_versagt`

namespace AustrianLawLean.KtnWBFG.Foerderungswerber

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine natürliche Person, die eine Förderung beantragt. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung.
    `haushalt` ist die Zahl der im gemeinsamen Haushalt lebenden Personen (ab 1), `einkommenCent` das Familieneinkommen in Cent. -/
structure Person where
  /-- § 5 Z 21 lit a: volljährig, oder ein begründeter Ausnahmefall (Wertung). -/
  volljaehrigOderAusnahme : Wertung
  /-- § 5 Z 21 lit b: Bedarf an dem geförderten Wohnraum ist nachgewiesen (Wertung). -/
  bedarf : Wertung
  /-- § 5 Z 21 lit c: erweisliche oder aus den Umständen hervorgehende Absicht der Nutzung als Hauptwohnsitz zur Befriedigung des
      dringenden Wohnbedürfnisses (Wertung). -/
  hauptwohnsitzAbsicht : Wertung
  /-- § 5 Z 21 lit d: Verpflichtung, die bisherige Wohnung binnen eines halben Jahres aufzugeben. -/
  altwohnungAufgabe : Bool
  /-- § 5 Z 21 lit f: österreichischer Staatsbürger oder gleichgestellt (Z 16). -/
  staatsbuergerOderGleichgestellt : Bool
  /-- Haushaltsgröße (Personen im gemeinsamen Haushalt, ab 1). -/
  haushalt : Nat
  /-- Jahreseinkommen (Familieneinkommen) in Cent. -/
  einkommenCent : Nat
  deriving Repr

/-- Ergebnis für die Förderung (Eigentum oder Ersterwerb) nach § 5a. -/
inductive Ausgang where
  /-- Versagt: nicht begünstigt, oder die Einkommensgrenze ist um mehr als 30 % überschritten (§ 5a Abs 1 Satz 2). -/
  | versagt
  /-- Gefördert mit der Kürzung um so viele Prozent (§ 5a Abs 3; 0 heißt: keine Kürzung). -/
  | gefoerdert (kuerzungProzent : Nat)
  /-- Nicht entschieden: eine Wertung zu § 5 Z 21 lit a bis c ist offen (kein feststehender Mangel). -/
  | offen
  deriving DecidableEq, Repr

/-- `Ausgang` ist flach: nur `offen` wird durch einen entschiedenen Ausgang verfeinert (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ausgang := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach .offen

/-- Die Beträge des höchstzulässigen Jahreseinkommens (§ 5 Z 22) in Cent: für eine Person, für zwei Personen, für jede weitere Person
    zusätzlich. Eine Verordnung nach Z 22 Satz 2 (Verbraucherpreisindex) setzt neue Beträge fest. -/
structure Grenzen where
  /-- Höchstzulässiges Jahreseinkommen bei einer Person, in Cent. -/
  einePerson : Nat
  /-- Höchstzulässiges Jahreseinkommen bei zwei Personen, in Cent. -/
  zweiPersonen : Nat
  /-- Zuschlag für jede weitere Person, in Cent. -/
  jedeWeitere : Nat
  deriving DecidableEq, Repr

/-- § 5 Z 22 Satz 1 (Gesetzestext): 48 000 Euro, 74 000 Euro, je weitere Person 7 000 Euro (ohne Indexanpassung). -/
def grundbetraege : Grenzen := ⟨4800000, 7400000, 700000⟩

/-- Kärntner Wohnbauförderungsverordnung 2025 (LGBl. Nr. 77/2025, `LKT40020750`, in Kraft seit 11. 12. 2025): 53 000 Euro, 82 000 Euro, je
    weitere Person 8 000 Euro. -/
def verordnung2025 : Grenzen := ⟨5300000, 8200000, 800000⟩

/-- Die nach der RIS-Abfrage vom 18. 12. 2026 geltenden Beträge: die der Verordnung 2025. -/
def geltend : Grenzen := verordnung2025

/-- § 5 Z 22: höchstzulässiges Jahreseinkommen in Cent nach den Beträgen `g` und der Haushaltsgröße `n`; `n ≤ 1` wird wie eine Person
    behandelt (Lesart). -/
def hoechstEinkommenCent (g : Grenzen) (n : Nat) : Nat :=
  if n ≤ 1 then g.einePerson else g.zweiPersonen + g.jedeWeitere * (n - 2)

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

/-- § 5 Z 21 lit a bis c, zusammen gelesen (Lesart): die drei Wertungen müssen alle erfüllt sein. -/
def persoenlicheWertung (p : Person) : Wertung :=
  Wertung.und p.volljaehrigOderAusnahme (Wertung.und p.bedarf p.hauptwohnsitzAbsicht)

/-- § 5 Z 21 lit d und f: die feststehenden Voraussetzungen (Verpflichtung zur Aufgabe der alten Wohnung, Staatsbürgerschaft oder
    Gleichstellung), Tatsachen. -/
def feststehendErfuellt (p : Person) : Bool :=
  p.altwohnungAufgabe && p.staatsbuergerOderGleichgestellt

/-- § 5a Abs 1 und 3: prozentuale Kürzung nach der Überschreitung der Einkommensgrenze. `none` heißt: mehr als 30 % über der
    Grenze, versagt. Die Grenzen sind ganzzahlig gerechnet: `einkommen * 100 ≤ grenze * 110` ist „bis 10 % überschritten“. -/
def kuerzungProzent (grenze einkommen : Nat) : Option Nat :=
  if einkommen ≤ grenze then some 0
  else if einkommen * 100 ≤ grenze * 110 then some 25
  else if einkommen * 100 ≤ grenze * 120 then some 50
  else if einkommen * 100 ≤ grenze * 130 then some 75
  else none

/-- Der Ausgang aus der persönlichen Wertung `pers` (lit a bis c) und der Kürzung (`none`: über 30 % Überschreitung, versagt). Über 30 %
    wird auch bei offener Wertung versagt (feststehend schlägt offen); sonst `gefoerdert` nur bei erfüllter, `offen` bei offener,
    `versagt` bei verneinter Wertung. -/
def ausgangMit (pers : Wertung) : Option Nat → Ausgang
  | none => .versagt
  | some k =>
    match pers with
    | .ja => .gefoerdert k
    | .nein => .versagt
    | .offen => .offen

/-- Ausgang für Eigentum oder Ersterwerb (§ 5a gilt für beide gleich): zuerst die feststehenden Voraussetzungen (Z 21 lit d und f), dann die
    Wertungen der lit a bis c und die Einkommensgrenze nach § 5a mit den Beträgen `g` (Z 22, in der Regel `geltend`). Fehlt eine feststehende
    Voraussetzung, ist das Ergebnis `versagt`, unabhängig vom Einkommen. Eine offene Wertung zu lit a bis c ergibt `offen`, es sei denn, ein
    feststehender Mangel oder die Überschreitung über 30 % versagt. Die Haushaltsgröße 0 gilt wie 1 (Lesart, `haushalt_null_wie_eins`). Die
    Ausnahmen zu lit d (Dienstnehmerwohnung, Zustimmung des Landes) sind nicht modelliert. `gefoerdert` heißt nur ‚nicht versagt‘, nicht
    ‚Förderung ist zu gewähren‘. -/
def ausgang (g : Grenzen) (p : Person) : Ausgang :=
  if feststehendErfuellt p = false then .versagt
  else ausgangMit (persoenlicheWertung p) (kuerzungProzent (hoechstEinkommenCent g p.haushalt) p.einkommenCent)

/-! ## Beispiele (Nicht-Leerheit, beide Seiten jeder Grenze) -/

/-- Eine alleinstehende volljährige Staatsbürgerin, die die Wohnung selbst nutzt und die alte Wohnung aufgibt, mit 53 000 Euro (genau die
    Grenze nach der Verordnung 2025). -/
def beispielPerson : Person :=
  { volljaehrigOderAusnahme := .ja, bedarf := .ja, hauptwohnsitzAbsicht := .ja, altwohnungAufgabe := true,
    staatsbuergerOderGleichgestellt := true, haushalt := 1, einkommenCent := 5300000 }

/-- Wie `beispielPerson`, aber mit 53 000,01 Euro: die Grenze um einen Cent überschritten, § 5a Abs 3 Z 1. -/
def beispielPersonCentUeber : Person :=
  { beispielPerson with einkommenCent := 5300001 }

/-- Eine Person mit 10 % Überschreitung (genau 58 300 Euro, 5 830 000 Cent). -/
def beispielZehnProzent : Person :=
  { beispielPerson with einkommenCent := 5830000 }

/-- Eine Person mit 6 360 001 Cent: knapp über 20 % Überschreitung, also Kürzung um 75 %. -/
def beispielZwanzigProzentPlus : Person :=
  { beispielPerson with einkommenCent := 6360001 }

/-- 30 % über der Grenze, exakt: 6 890 000 Cent. -/
def beispielDreissigProzent : Person :=
  { beispielPerson with einkommenCent := 6890000 }

/-- 30 % plus ein Cent: versagt. -/
def beispielDreissigProzentPlus : Person :=
  { beispielPerson with einkommenCent := 6890001 }

/-- Kein Staatsbürger und nicht gleichgestellt, Einkommen weit unter der Grenze. -/
def beispielOhneStaatsbuerger : Person :=
  { beispielPerson with staatsbuergerOderGleichgestellt := false, einkommenCent := 1000000 }

/-- Zwei Personen im Haushalt: die Grenze liegt bei 82 000 Euro. -/
def beispielZweiPersonen : Person :=
  { beispielPerson with haushalt := 2, einkommenCent := 8200000 }

/-! ## Sätze -/

/-- Die Grenzen der Haushaltsgröße nach der Verordnung 2025: 53 000, 82 000, 90 000 und 114 000 Euro für eine, zwei, drei und sechs Personen, in Cent. -/
theorem grenze_werte :
    hoechstEinkommenCent geltend 1 = 5300000 ∧ hoechstEinkommenCent geltend 2 = 8200000 ∧ hoechstEinkommenCent geltend 3 = 9000000 ∧
      hoechstEinkommenCent geltend 6 = 11400000 := by
  decide

/-- Die Grundbeträge des Gesetzestextes (§ 5 Z 22 Satz 1): 48 000, 74 000, 81 000 und 102 000 Euro für eine, zwei, drei und sechs Personen, in Cent. -/
theorem grundbetraege_werte :
    hoechstEinkommenCent grundbetraege 1 = 4800000 ∧ hoechstEinkommenCent grundbetraege 2 = 7400000 ∧
      hoechstEinkommenCent grundbetraege 3 = 8100000 ∧ hoechstEinkommenCent grundbetraege 6 = 10200000 := by
  decide

/-- Die Indexanpassung ändert das Ergebnis: Eine Person mit 60 000 Euro liegt nach der Verordnung 2025 13,2 % über der Grenze (Kürzung um 50 %),
    mit den Grundbeträgen 25 % über der Grenze (Kürzung um 75 %). -/
theorem grenzen_unterscheiden_sich :
    ausgang geltend { beispielPerson with einkommenCent := 6000000 } = .gefoerdert 50 ∧
    ausgang grundbetraege { beispielPerson with einkommenCent := 6000000 } = .gefoerdert 75 := by
  decide

/-- Haushaltsgröße 0 wird wie eine Person behandelt (Lesart). -/
theorem haushalt_null_wie_eins :
    hoechstEinkommenCent geltend 0 = hoechstEinkommenCent geltend 1 ∧
    ausgang geltend { beispielPerson with haushalt := 0 } = ausgang geltend beispielPerson := by
  decide

/-- Monotonie der Einkommensgrenze: mehr Personen im Haushalt heißt nie eine niedrigere Grenze, für jedes Paar `n ≤ m`, wenn die Grenze für
    zwei Personen nicht unter der für eine liegt (so in den Grundbeträgen und in der Verordnung). -/
theorem grenze_monoton (g : Grenzen) (hg : g.einePerson ≤ g.zweiPersonen) (n m : Nat) (hnm : n ≤ m) :
    hoechstEinkommenCent g n ≤ hoechstEinkommenCent g m := by
  unfold hoechstEinkommenCent
  have h1 : g.jedeWeitere * (n - 2) ≤ g.jedeWeitere * (m - 2) := Nat.mul_le_mul_left _ (by omega)
  split <;> split <;> omega

/-- Die Einkommensgrenze ist scharf auf den Cent: bei einer Person bis 53 000,00 Euro keine Kürzung, ab 53 000,01 Euro Kürzung um 25 %
    (§ 5a Abs 3 Z 1; kein Versagungsgrund nach § 5a Abs 1). Nur für die Haushaltsgröße 1 gezeigt, allgemein siehe
    `einkommen_grenze_scharf_allgemein`. -/
theorem einkommen_grenze_scharf :
    kuerzungProzent (hoechstEinkommenCent geltend 1) 5300000 = some 0 ∧
      kuerzungProzent (hoechstEinkommenCent geltend 1) 5300001 = some 25 := by
  decide

/-- Die Schärfe der Grenze gilt für jede Grenze ab 10 Cent: das Einkommen genau an der Grenze wird nicht gekürzt, einen Cent darüber um 25 %. -/
theorem einkommen_grenze_scharf_allgemein (g : Nat) (h : 10 ≤ g) :
    kuerzungProzent g g = some 0 ∧ kuerzungProzent g (g + 1) = some 25 := by
  unfold kuerzungProzent
  have h1 : ¬ g + 1 ≤ g := by omega
  have h2 : (g + 1) * 100 ≤ g * 110 := by omega
  simp [h1, h2]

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
theorem ohne_staatsbuerger_versagt (g : Grenzen) (p : Person) (h : p.staatsbuergerOderGleichgestellt = false) :
    ausgang g p = .versagt := by
  unfold ausgang feststehendErfuellt
  simp [h]

/-- Dasselbe für die Verpflichtung zur Aufgabe der alten Wohnung (lit d). -/
theorem ohne_altwohnungsaufgabe_versagt (g : Grenzen) (p : Person) (h : p.altwohnungAufgabe = false) :
    ausgang g p = .versagt := by
  unfold ausgang feststehendErfuellt
  simp [h]

/-- Die drei Wertungen zu § 5 Z 21 lit a bis c wirken einzeln: ist eine verneint, `versagt`; ist eine offen (und keine verneint), `offen`; sonst
    gilt die Kürzung nach dem Einkommen. Über 30 % Überschreitung wird auch bei offener Wertung versagt. -/
theorem persoenliche_wertungen :
    ausgang geltend { beispielPerson with volljaehrigOderAusnahme := .nein } = .versagt ∧
    ausgang geltend { beispielPerson with bedarf := .nein } = .versagt ∧
    ausgang geltend { beispielPerson with hauptwohnsitzAbsicht := .nein } = .versagt ∧
    ausgang geltend { beispielPerson with volljaehrigOderAusnahme := .offen } = .offen ∧
    ausgang geltend { beispielPerson with bedarf := .offen } = .offen ∧
    ausgang geltend { beispielPerson with hauptwohnsitzAbsicht := .offen } = .offen ∧
    ausgang geltend { beispielPerson with bedarf := .offen, hauptwohnsitzAbsicht := .nein } = .versagt ∧
    ausgang geltend { beispielDreissigProzentPlus with bedarf := .offen } = .versagt ∧
    ausgang geltend { beispielZehnProzent with bedarf := .offen } = .offen ∧
    ausgang geltend beispielZehnProzent = .gefoerdert 25 := by
  decide

/-- Der Ausgang ist monoton in der persönlichen Wertung: Entscheidet man eine offene Wertung, verfeinert sich der Ausgang (`offen` wird zu
    einem entschiedenen Ausgang, Entschiedenes bleibt). -/
theorem ausgang_monoton_wertung (w w' : Wertung) (k : Option Nat) (h : Wertung.Verfeinert w w') :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert (ausgangMit w k) (ausgangMit w' k) := by
  show ausgangMit w k = .offen ∨ ausgangMit w k = ausgangMit w' k
  rcases h with h | h
  · subst h
    cases k <;> simp [ausgangMit]
  · subst h
    exact Or.inr rfl

/-- § 15 Abs 3: die förderbare Nutzfläche (Bemessungsgröße, keine Zulässigkeitsgrenze nach § 15 Abs 1): bei einer Person 50 m²,
    bei sechs Personen 115 m², bei sieben 125 m². -/
theorem nutzflaeche_stufen :
    foerderbareNutzflaecheM2 2 = 65 ∧ foerderbareNutzflaecheM2 3 = 75 ∧ foerderbareNutzflaecheM2 4 = 90 ∧
      foerderbareNutzflaecheM2 5 = 105 := by
  decide

/-- Ergänzung zu `nutzflaeche_stufen`: die förderbare Nutzfläche bei einer, sechs und sieben Personen (§ 15 Abs 3). -/
theorem nutzflaeche_grenzen :
    foerderbareNutzflaecheM2 1 = 50 ∧ foerderbareNutzflaecheM2 6 = 115 ∧ foerderbareNutzflaecheM2 7 = 125 := by
  decide

/-- Ersterwerb § 22 Abs 1 Z 5: bei fünf Personen gilt 130 m², bei sechs Personen 150 m². -/
theorem ersterwerb_6_personen :
    ersterwerbNutzflaecheGrenzeM2 5 = 130 ∧ ersterwerbNutzflaecheGrenzeM2 6 = 150 := by
  decide

/-- Nicht-Leerheit der Ausgänge: Förderung ohne Kürzung, mit 25 % Kürzung, versagt, offen. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ausgang geltend beispielPerson = .gefoerdert 0 ∧
      ausgang geltend beispielZehnProzent = .gefoerdert 25 ∧
      ausgang geltend beispielDreissigProzentPlus = .versagt ∧
      ausgang geltend { beispielPerson with bedarf := .offen } = .offen := by
  decide

-- Beispiel zu `ueber_30_prozent_versagt`: 30 % plus ein Cent ergibt versagt.
example : ausgang geltend beispielDreissigProzentPlus = .versagt := by
  decide

-- Beispiel zu `ohne_staatsbuerger_versagt`: derselbe Fall ohne Staatsbürgerschaft ist versagt.
example : ausgang geltend beispielOhneStaatsbuerger = .versagt := by
  decide

-- Beispiel zu `grenze_monoton`: zwei Personen mit 82 000 Euro bekommen die Förderung ungekürzt, eine Person mit dem gleichen Einkommen
-- (55 % über der Grenze) nicht.
example : ausgang geltend beispielZweiPersonen = .gefoerdert 0 := by
  decide

example : ausgang geltend { beispielZweiPersonen with haushalt := 1 } = .versagt := by
  decide

end AustrianLawLean.KtnWBFG.Foerderungswerber
