import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Wohnunterstützungsgesetz (StWUG): Haushaltseinkommen und Höhe der Förderung (§ 4)

Fassung: RIS, Landesrecht Steiermark, StWUG (Gesetzesnummer `20001325`), Fassung vom 28. Dezember 2026 (letzte Änderung
LGBl. Nr. 26/2026). Stammfassung LGBl. Nr. 106/2016. Dokumentnummern der zitierten Fassungen (RIS, Fassung vom 28. Dezember 2026): § 4 `LST40035859`
(ab 1. April 2026), § 5 `LST40022836` (ab 10. Juli 2018), § 6 `LST40020284` (ab 1. September 2016), § 7 `LST40035860` (ab 1. April 2026), § 10 `LST40035862` (ab 21. März 2026), § 4 Abs 6 bis 8 in der Fassung
ab 1. Mai 2024 (§ 10 Abs 10, LGBl. Nr. 44/2024). § 4 Abs 10 in der Fassung bis 31. Dezember 2025 (`LST40032541`, `historisch`).

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 4 Abs 3:** „Als Haushaltseinkommen gilt die Summe der Einkommen der Förderungswerber und der mit ihm im gemeinsamen Haushalt
  lebenden Angehörigen gemäß § 36a AVG.“ (Auszug; für Studierende gilt eine eigene Regel, nicht modelliert.)
* **§ 4 Abs 4:** „Der Bemessung ist das Haushaltseinkommen gemäß Abs. 3 geteilt durch die Summe folgender Werte zu Grunde zu
  legen: 1. Haushalt: 0,5 2. je volljähriger Person: 0,5 3. je minderjähriger Person: 0,3 4. je Person a) für die erhöhte
  Familienbeihilfe bezogen wird: 0,8 b) die einen Behindertenpass gemäß § 45 Bundesbehindertengesetz (BBG) oder die
  Voraussetzungen gemäß § 40 BBG durch die Nachweise gemäß § 41 BBG vorweisen kann: 0,8.“
* **§ 4 Abs 6:** „Der Höchstbetrag der Förderung beträgt 1. für eine Person 188,25 Euro; […] 8. ab acht Personen 310,60 Euro.“
* **§ 4 Abs 7:** „Der Höchstbetrag der Förderung kann nur gewährt werden, wenn das Haushaltseinkommen gemäß Abs. 4 1.217,96 Euro
  nicht übersteigt (Untergrenze).“ (Fassung des Gesetzes; die Verordnung passt den Betrag nach Abs 10 Z 2 an.)
* **§ 4 Abs 8:** „Eine Förderung kann nur gewährt werden, wenn das Haushaltseinkommen gemäß Abs. 4 1.414,00 Euro nicht übersteigt
  (Obergrenze).“ (ebenso; Anpassung nach Abs 10 Z 3.)
* **§ 4 Abs 9:** „Die Förderung ist mit den Wohnungskosten, das sind die tatsächlich aufgewendeten Kosten für Miete, Strom,
  Betriebskosten einschließlich Heizung, begrenzt.“
* **§ 5 Abs 2 Satz 2:** „Eine Förderung ist jedenfalls nicht zu gewähren, wenn die Bemessung ergibt, dass sie 10 Euro monatlich
  nicht übersteigt.“
* **§ 7 Abs 2 Satz 1:** „Förderungswerber sind verpflichtet, sämtliche Tatsachen, die eine Änderung der Höhe oder den Verlust der
  Förderung zur Folge haben können, innerhalb von zwei Wochen nach deren Bekanntwerden zu melden.“
* **§ 7 Abs 3 Satz 1:** Zurückzuzahlen ist, was zu Unrecht empfangen wurde (etwa wegen verletzter Meldepflicht) „oder die trotz
  rechtzeitiger Meldung durch die Förderungswerber vor Auszahlung nicht mehr herabgesetzt oder eingestellt werden konnten“,
  „wenn sie den Betrag von 10 Euro übersteigen“.
* **§ 6 Abs 2 Z 1:** Gewährt wird „ab 1. des Monats der Antragstellung, wenn zu diesem Zeitpunkt bereits ein aufrechtes
  Mietverhältnis besteht und die vollständigen Unterlagen des Förderungsansuchens bis spätestens 15. des laufenden Monats (Werktag)
  eingelangt sind“.
* **§ 7 Abs 1 Satz 1:** Die Wohnungskosten sind „durch Vorlage von Zahlungsbelegen gleichzeitig mit dem Förderansuchen, spätestens
  aber einen Monat nach diesem Zeitpunkt nachzuweisen“.
* **§ 4 Abs 10 Z 2, Fassung bis 31. Dezember 2025:** „ab dem Jahr 2025 jeweils zu Beginn des Kalenderjahres die Höchstbeträge der
  Förderung (Abs. 6) und die Änderung der Untergrenze (Abs. 7) unter Bedachtnahme auf den Ausgleichszulagenrichtsatz gemäß § 293
  Abs. 1 lit. a bb) ASVG;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Beträge in zwei Fassungen

Untergrenze und Obergrenze sind nach § 4 Abs 10 Z 2 und 3 StWUG durch die Landesregierung anzupassen; die Verordnung tut das
(StWUG-DVO, § 4 Abs 1 und 2, seit 1. Jänner 2026). Für die Grenzen gelten deshalb die Beträge der Verordnung. Beim Höchstbetrag
(§ 4 Abs 6 StWUG gegen § 5 StWUG-DVO) kommt es auf das Jahr an: § 4 Abs 10 Z 2 nannte bis 31. Dezember 2025 auch „die
Höchstbeträge der Förderung (Abs. 6)“, § 5 der Verordnung (seit 1. Jänner 2025) hatte damit eine ausdrückliche Grundlage, und für 2025
gelten deren Beträge. Seit dem 1. Jänner 2026 (LGBl. Nr. 116/2025, § 10 Abs 12) darf die Verordnung den Höchstbetrag nicht mehr
jährlich ändern. § 5 ist nicht aufgehoben. Ob seine Beträge seither weitergelten oder die des Gesetzes, sagt der Gesetzestext nicht:
für § 5 spricht, dass er rechtmäßig erlassen wurde und noch in der Verordnung steht; dagegen, dass § 4 Abs 6 selbst andere
Beträge nennt. Der Wegfall der Ermächtigung allein beantwortet das nicht. Die Materialien zu LGBl. Nr. 116/2025 sind nicht
geprüft; das Modell lässt 2026 offen (`StWUGDVO.Verordnung.hoechstbetraegeAm`). Beträge in Cent.

## Geltungsbeginn

§ 4 steht in der Fassung LST40035859, in Kraft seit dem 1. April 2026 (§ 10 Abs 13). Die Beträge des
§ 4 Abs 6 bis 8 gelten in der Fassung ab 1. Mai 2024 (§ 10 Abs 10, LGBl. Nr. 44/2024); für frühere Jahre ist nichts modelliert.
`gesetzAm stichtag` liefert die Beträge des Gesetzes nur vom 1. Mai bis 31. Dezember 2024, also bevor die
jährliche Änderung der Grenzen durch Verordnung einsetzt (ab dem Jahr 2025, § 4 Abs 10 Z 2 und 3), sonst `none`. Die Werte `gesetz.untergrenze` und `gesetz.obergrenze`
sind die im Gesetz stehenden; angewendet werden seit 2025 die nach § 4 Abs 10 Z 2 und 3 jährlich geänderten Beträge der
Verordnung (`StWUGDVO/Verordnung.lean`).
Übergangsbestimmungen (§ 8a, § 8b) sind nicht modelliert; anhängige Verfahren laufen nach der alten Fassung weiter.

## Modell

Ein Haushalt besteht aus Erwachsenen (Förderungswerber mitgezählt, Lesart) und Minderjährigen. `besonders` zählt davon die
Personen mit dem Merkmal des § 4 Abs 4 Z 4; der Wert 0,8 kommt zum Wert der Person dazu (jede Person einmal, auch wenn sie beide
Merkmale hat; Lesart). Als „Personen“ des Höchstbetrags (§ 4 Abs 6)
zählen Volljährige und Minderjährige zusammen (Lesart). Die Teiler sind in Zehntel gerechnet (`0,5` ist 5),
damit alle Rechnungen in ganzen Zahlen bleiben.

Die Freibeträge für minderjährige Personen (DVO § 2 Abs 2a) werden vom Haushaltseinkommen abgezogen, bevor es geteilt wird
(Lesart: die Verordnung nennt den Abzug vor der Bemessung; die Reihenfolge ist nicht ausdrücklich geregelt).
Rundung: Die Entscheidung über die 10-Euro-Grenze wird exakt getroffen (`bemessungNichtEntgegen`). Eine Rundung der Höhe auf Cent ist nicht
geregelt; `foerderungFloor` rundet nur zur Anzeige ab.

## Rechtsprechung

* VfGH 28. 9. 2017, G31/2017 (ECLI:AT:VFGH:2017:G31.2017), zur Stammfassung: Der Antrag auf Aufhebung von Teilen des § 4 wurde
  abgewiesen bzw. zurückgewiesen. Zur Rechtsnatur (Erwägungen, IV.2.2.4): ECLI:AT:VFGH:2017:G31.2017 »Das StWUG stellt daher ein Selbstbindungs- oder Statutargesetz dar, das zunächst nur die Verwaltung binden soll«
  Damals standen die Beträge noch in der Verordnung; heute nennt § 4 Abs 6 bis 8 sie selbst. Wie sich das auf den Höchstbetrag
  der Verordnung auswirkt, sagt die Entscheidung nicht.

Abfragen (RIS, 28. Dezember 2026): Suchworte „Wohnunterstützung“ in den Entscheidungstexten: VwGH 0 Treffer, VfGH 5 (darunter
G31/2017), LVwG 16 (nach den angeführten Normen keine zum StWUG).

## Befunde

* Die Beträge des Gesetzes in § 4 Abs 6 bis 8 stehen in der Fassung ab dem 1. Mai 2024 (LGBl. Nr. 44/2024, § 10 Abs 10). Die
  geltenden Grenzen der Verordnung stehen seit dem 1. Jänner 2026 (DVO § 8 Abs 13); § 4 Abs 10 Z 2 gilt seit diesem Tag in der
  Fassung LGBl. Nr. 116/2025 (§ 10 Abs 12).
* Gesetz und Verordnung nennen verschiedene Höchstbeträge (§ 4 Abs 6 gegen DVO § 5). Bis 2025 durfte die Verordnung sie ändern,
  seit 2026 nicht mehr.
* Ein Anspruch besteht nicht (§ 1 Abs 2); das Modell sagt nur, ob Einkommen, 10-Euro-Grenze und Wohnungskosten der Förderung
  entgegenstehen, nie dass sie gewährt wird.

## Nicht modelliert

* § 2 Abs 7 (nur Mieter nach § 1 des Mietrechtsgesetzes, nicht wer selbst Miteigentümer der Liegenschaft oder Angehöriger des
  Vermieters ist; Untermieter nur in bestimmten geförderten Wohnungen; Benützer von Dienst-, Natural- oder Werkswohnungen ohne
  Mietvertrag): Eingabe.
* § 2 (Förderungswerber, Hauptwohnsitz, Staatsangehörigkeit, Aufenthaltstitel, Deutschkenntnisse): Tatsachen außerhalb der
  Einkommensrechnung. Eingabe.
* § 3 (Nutzung als Hauptwohnsitz, Mietvertrag mit Gebührenvermerk oder schriftlich, Dienstwohnung): Eingabe.
* § 4 Abs 2 (was als Einkommen gilt: Pflegegeld, erhöhte Familienbeihilfe, endbesteuerte Kapitalerträge und Ähnliches) und
  § 4 Abs 3 Satz 2 (Studierende): Eingabe, bereits als Einkommen in Cent.
* § 4 Abs 5 (Verwertung von Vermögen) und DVO § 3 (Freibetrag 10.000 Euro): nicht modelliert.
* § 2 Abs 8 (kein Förderungswerber, wer die Voraussetzungen für eine Mietzinsbeihilfe nach § 20 StBHG oder für Sozialunterstützung
  nach dem StSUG erfüllt): nicht geprüft; Eingabe.
* Einkommen für § 4 Abs 3 und 4 (Monatsbetrag): DVO § 2 Abs 2 rechnet das Jahresnettoeinkommen samt Sonderzahlungen durch zwölf;
  das Modell nimmt die Monatsbeträge als Eingabe.
* § 6 Abs 2 Z 2 (sonst ab dem Monatsersten nach den vollständigen Unterlagen) und der Schlusssatz (in berücksichtigungswürdigen
  Fällen bis zu sechs Monate davor): nicht gerechnet; § 6 Abs 1 und 3 (höchstens ein Jahr; Erlöschen): nicht modelliert.
* § 5 Abs 2 Satz 1 (Entscheidung binnen drei Monaten), § 2 Abs 1 und 2
  (Alter, mehr als fünf Jahre Hauptwohnsitz).
* § 7 Abs 1 Satz 2 (Nachweise auf Nachfrage), § 7 Abs 2 Satz 2 (Einstellung, Neuberechnung) und § 7 Abs 3 (Rückzahlung über
  10 Euro), § 8 (Datenverarbeitung), § 8a und § 8b (Übergangsbestimmungen zu
  LGBl. 13/2017 und 44/2024): nicht modelliert. § 8c (Rückwirkung von Verordnungen) und § 8d (personenbezogene Bezeichnungen)
  haben keine Rechtsfolge für die Berechnung.
* Rundung (keine Regel im Gesetz) und die Beträge vor dem 1. Mai 2024: nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Meldefrist (§ 7 Abs 2): Ob die zwei Wochen sich verlängern, wenn der letzte Tag ein Samstag, Sonntag oder Feiertag ist, sagt das
  Gesetz nicht; `meldungRechtzeitig` bleibt für diese Tage offen.
* Höchstbetrag seit 2026: § 4 Abs 6 StWUG und § 5 StWUG-DVO nennen für dieselbe Personenzahl verschiedene Beträge (eine Person:
  188,25 und 196,91 Euro). § 4 Abs 10 Z 2 nannte bis 31. Dezember 2025 die Höchstbeträge; seit 1. Jänner 2026 nennt er sie nicht
  mehr, § 5 ist aber nicht aufgehoben. § 5 der Verordnung trat am 1. Mai 2024 außer Kraft (DVO § 8 Abs 11), am selben Tag kam der
  Höchstbetrag ins Gesetz (§ 10 Abs 10); seit dem 1. Jänner 2025 gibt es § 5 der Verordnung wieder (DVO § 8 Abs 12). Das Modell
  führt für 2026 beide (`verordnung` und `verordnungMitGesetzHoechstbetrag` in `StWUGDVO/Verordnung.lean`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 3, 4, 6 bis 9 StWUG, § 5 Abs 2, § 6 Abs 2, § 7 Abs 1 und 2 StWUG | `lage_monoton`, `meldung_wohnunterstuetzung_grenzen`, `unterlagen_beleg_grenzen`, Beispiele zur Untergrenze und Obergrenze

namespace AustrianLawLean.StWUG.Wohnunterstuetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Tatsachen eines Haushalts für § 4 Abs 4 (Pflichtfelder, keine Voreinstellungen). -/
structure Haushalt where
  /-- volljährige Personen im Haushalt, Förderungswerber eingeschlossen (§ 4 Abs 4 Z 2). Lesart: gezählt werden die Angehörigen
  nach § 36a AVG, deren Einkommen § 4 Abs 3 zusammenrechnet; ob andere Mitbewohner zählen, sagt § 4 Abs 4 nicht ausdrücklich. -/
  erwachsene : Nat
  /-- minderjährige Personen im Haushalt (§ 4 Abs 4 Z 3, DVO § 2 Abs 2a) -/
  minderjaehrige : Nat
  /-- davon (unter `erwachsene` oder `minderjaehrige` schon gezählt): Personen mit erhöhter Familienbeihilfe oder Behindertenpass
  (§ 4 Abs 4 Z 4), je Person einmal -/
  besonders : Nat

/-- Mögliche Eingabe: mindestens eine volljährige Person (§ 2 Abs 1) und nicht mehr Personen mit Merkmal als Personen. -/
def Haushalt.moeglich (h : Haushalt) : Bool :=
  decide (1 ≤ h.erwachsene) && decide (h.besonders ≤ h.erwachsene + h.minderjaehrige)

/-- Teiler des § 4 Abs 4 in Zehntel: 0,5 für den Haushalt, 0,5 je volljähriger Person, 0,3 je minderjähriger
Person, 0,8 je Person mit dem Merkmal der Z 4. -/
def teiler (h : Haushalt) : Nat :=
  5 + 5 * h.erwachsene + 3 * h.minderjaehrige + 8 * h.besonders

/-- Einkommensfreibeträge je Monat für minderjährige Personen in Cent (DVO § 2 Abs 2a: 130,00 / 175,00 / 220,00 Euro). -/
def freibetragMinderjaehrige : Nat → Nat
  | 0 => 0
  | 1 => 13000
  | 2 => 30500
  | n + 3 => 30500 + 22000 * (n + 1)

/-- Das für die Bemessung maßgebliche Haushaltseinkommen (in Cent), nach Abzug der Freibeträge. Ein Abzug, der das Einkommen
übersteigt, ergibt 0 (Nat-Abzug, keine negativen Einkommen). -/
def bemessbaresEinkommen (h : Haushalt) (einkommen : Nat) : Nat :=
  einkommen - freibetragMinderjaehrige h.minderjaehrige

/-- Grenzen und Höchstbeträge einer Fassung in Cent. `hoechstbetrag n` gilt für n Personen im Haushalt (Erwachsene und
Minderjährige); ab acht Personen der Wert für 8. -/
structure Grenzen where
  untergrenze : Nat
  obergrenze : Nat
  hoechstbetrag : Nat → Nat

/-- Höchstbetrag nach der Tabelle; die Zahl der Personen wird ab 8 gedeckelt. -/
def tabelle (werte : Nat → Nat) (n : Nat) : Nat :=
  if n ≤ 1 then werte 1 else if n ≥ 8 then werte 8 else werte n

/-- Gesetzliche Fassung (§ 4 Abs 6 bis 8 StWUG), in Cent. -/
def gesetz : Grenzen where
  untergrenze := 121796
  obergrenze := 141400
  hoechstbetrag := tabelle fun
    | 1 => 18825
    | 2 => 23531
    | 3 => 25413
    | 4 => 27296
    | 5 => 28237
    | 6 => 29178
    | 7 => 30119
    | _ => 31060

/-- Lage des bemessbaren Einkommens gegenüber den Grenzen (§ 4 Abs 7 und 8). `ueberObergrenze` heißt: keine Förderung;
`volleFoerderung` heißt: bis zur Untergrenze gilt der volle Höchstbetrag; `anteilig` heißt: dazwischen. -/
inductive Lage where
  | ueberObergrenze
  | volleFoerderung
  | anteilig
  deriving DecidableEq, Repr

/-- Lage des Haushalts (Lesart: die Grenzen übergibt der Aufrufer, `verordnung` für 2026). Vergleich in Kreuzmultiplikation: Einkommen (Cent) mal 10 gegen Grenze (Cent) mal Teiler (Zehntel). -/
def lage (g : Grenzen) (h : Haushalt) (einkommen : Nat) : Lage :=
  let e := bemessbaresEinkommen h einkommen
  if e * 10 > g.obergrenze * teiler h then .ueberObergrenze
  else if e * 10 ≤ g.untergrenze * teiler h then .volleFoerderung
  else .anteilig

/-- Förderung in Cent vor Begrenzung durch die Wohnungskosten, nach der Formel des DVO § 6 (abgerundet, nur zur Anzeige:
die Entscheidung über die 10-Euro-Grenze trifft `bemessungNichtEntgegen` exakt; der abgerundete Wert kann 10,00 Euro zeigen, obwohl der exakte
Wert darüber liegt, zum Beispiel bei 1.661,12 Euro nach der Verordnung).
Im Bereich `anteilig` gilt: Höchstbetrag mal (Obergrenze − Bemessungseinkommen) durch (Obergrenze − Untergrenze). -/
def foerderungFloor (g : Grenzen) (h : Haushalt) (einkommen : Nat) : Nat :=
  let e := bemessbaresEinkommen h einkommen
  let hb := g.hoechstbetrag (h.erwachsene + h.minderjaehrige)
  match lage g h einkommen with
  | .ueberObergrenze => 0
  | .volleFoerderung => hb
  | .anteilig => hb * (g.obergrenze * teiler h - e * 10) / (teiler h * (g.obergrenze - g.untergrenze))

/-- § 5 Abs 2 und § 4 Abs 9: Die Förderung ist nicht zu gewähren, wenn sie 10 Euro monatlich nicht übersteigt, und höchstens in
Höhe der Wohnungskosten zu gewähren. `some true` heißt nur: Einkommen, 10-Euro-Grenze und Wohnungskosten stehen nicht entgegen
(die übrigen Voraussetzungen sind nicht geprüft, ein Rechtsanspruch besteht nach § 1 Abs 2 nicht); `none` bei unmöglichem
Haushalt. Die Prüfung `> 1000` gilt für den exakten Wert (Kreuzmultiplikation), nicht für den abgerundeten. -/
def bemessungNichtEntgegen (g : Grenzen) (h : Haushalt) (einkommen wohnkosten : Nat) : Option Bool :=
  let e := bemessbaresEinkommen h einkommen
  let hb := g.hoechstbetrag (h.erwachsene + h.minderjaehrige)
  let exakt : Bool :=
    match lage g h einkommen with
    | .ueberObergrenze => false
    | .volleFoerderung => hb > 1000
    | .anteilig => hb * (g.obergrenze * teiler h - e * 10) > 1000 * (teiler h * (g.obergrenze - g.untergrenze))
  if h.moeglich then some (exakt && wohnkosten > 1000) else none

/-- Beträge des Gesetzes am Stichtag: vom 1. Mai 2024 (§ 10 Abs 10) bis 31. Dezember 2024, also bevor die Grenzen jährlich durch
Verordnung geändert werden (§ 4 Abs 10 Z 2 und 3, ab dem Jahr 2025); sonst `none`. -/
def gesetzAm (stichtag : Datum) : Option Grenzen :=
  if Datum.le ⟨2024, 5, 1⟩ stichtag && Datum.le stichtag ⟨2024, 12, 31⟩ then some gesetz else none

example : (gesetzAm ⟨2024, 4, 30⟩).isNone = true := by decide
example : (gesetzAm ⟨2024, 5, 1⟩).isSome = true := by decide
example : (gesetzAm ⟨2024, 12, 31⟩).isSome = true := by decide
example : (gesetzAm ⟨2025, 1, 1⟩).isNone = true := by decide

/-- § 7 Abs 2 Satz 1: Meldung „innerhalb von zwei Wochen“ nach dem Bekanntwerden einer Tatsache, die die Höhe ändern oder zum Verlust
der Förderung führen kann (ob sie das kann, ist vorausgesetzt). Fällt der 14. Tag auf einen Samstag, Sonntag oder Feiertag, ist
die Zeit bis zum nächsten Werktag offen. `none` vor dem 1. April 2026 (§ 10 Abs 13; ältere Fassung nicht modelliert). -/
def meldungRechtzeitig (bekannt meldung : Datum) : Option Wertung :=
  if Datum.lt bekannt ⟨2026, 4, 1⟩ then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage bekannt 14) meldung)

/-- Grenzen der Meldefrist: bekannt am Montag, 11. Jänner 2027: der 25. ist rechtzeitig, der 26. nicht. Bekannt am Samstag,
9. Jänner 2027: Der 14. Tag ist Samstag, der 23.; am Montag, dem 25., ist es offen, am 26. zu spät. -/
theorem meldung_wohnunterstuetzung_grenzen :
    meldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = some .ja ∧
    meldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = some .nein ∧
    meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 23⟩ = some .ja ∧
    meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 25⟩ = some .offen ∧
    meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 26⟩ = some .nein ∧
    meldungRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ = none := by decide +kernel

/-- § 6 Abs 2 Z 1: Ob die Förderung schon ab dem Ersten des Monats der Antragstellung zu gewähren ist, soweit es auf Mietverhältnis
und Unterlagen ankommt. `ja`: Mietverhältnis bestand, vollständige Unterlagen bis zum 15. dieses Monats eingelangt. Ist der 15.
ein Samstag, Sonntag oder Feiertag, ist die Zeit bis zum nächsten Werktag offen. `nein` heißt nicht ‚keine Förderung‘, sondern Z 2
(ab dem folgenden Monatsersten; rückwirkend nur in berücksichtigungswürdigen Fällen). `none` für Anträge vor dem 1. September
2016 und Unterlagen aus einem früheren Monat als der Antrag (unmöglich). -/
def abAntragsmonat (antrag eingelangt : Datum) (mietverhaeltnisBestand : Bool) : Option Wertung :=
  if Datum.lt antrag ⟨2016, 9, 1⟩ || Datum.lt eingelangt ⟨antrag.jahr, antrag.monat, 1⟩ then none
  else if !mietverhaeltnisBestand then some .nein
  else some (rechtzeitigMitOderOhneVerschiebung ⟨antrag.jahr, antrag.monat, 15⟩ eingelangt)

/-- § 7 Abs 1 Satz 1: Zahlungsbelege mit dem Ansuchen, spätestens einen Monat danach. Fällt das Ende auf einen Samstag, Sonntag oder
Feiertag, ist die Zeit bis zum nächsten Werktag offen. `none` für Ansuchen vor dem 1. April 2026 (ältere Fassung nicht geprüft). -/
def belegeRechtzeitig (ansuchen vorlage : Datum) : Option Wertung :=
  if Datum.lt ansuchen ⟨2026, 4, 1⟩ then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ansuchen 1) vorlage)

/-- Grenzen: Antrag im Jänner 2027: der 15. (Freitag) ist rechtzeitig, der 16. (Samstag) nicht. Antrag im Mai 2027: Der 15. ist ein
Samstag, der 17. Pfingstmontag: bis 15. ja, bis Dienstag, 18. Mai, offen, am 19. nicht. Belege: Ansuchen am
11. Jänner 2027: 11. Februar rechtzeitig, 12. Februar nicht. -/
theorem unterlagen_beleg_grenzen :
    abAntragsmonat ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ true = some .ja ∧
    abAntragsmonat ⟨2027, 1, 4⟩ ⟨2027, 1, 16⟩ true = some .nein ∧
    abAntragsmonat ⟨2027, 5, 3⟩ ⟨2027, 5, 15⟩ true = some .ja ∧
    abAntragsmonat ⟨2027, 5, 3⟩ ⟨2027, 5, 18⟩ true = some .offen ∧
    abAntragsmonat ⟨2027, 5, 3⟩ ⟨2027, 5, 19⟩ true = some .nein ∧
    abAntragsmonat ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ false = some .nein ∧
    abAntragsmonat ⟨2027, 1, 4⟩ ⟨2026, 12, 31⟩ true = none ∧
    belegeRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 11⟩ = some .ja ∧
    belegeRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 12⟩ = some .nein ∧
    belegeRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 4, 30⟩ = none := by decide +kernel

/-- Erste Tage des Modells und der Monatserste: Antrag am 1. September 2016 (davor nichts), Unterlagen am Ersten des Antragsmonats;
Ansuchen am 1. April 2026. -/
example : abAntragsmonat ⟨2016, 9, 1⟩ ⟨2016, 9, 1⟩ true = some .ja ∧ abAntragsmonat ⟨2016, 8, 31⟩ ⟨2016, 9, 1⟩ true = none ∧
    abAntragsmonat ⟨2027, 1, 4⟩ ⟨2027, 1, 1⟩ true = some .ja ∧ belegeRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 30⟩ = some .ja := by
  decide +kernel

/-! ## Beispiele und Grenzen (auf beiden Seiten jeder Grenze) -/

/-- Ein Erwachsener allein: Teiler 1,0 (Haushalt 0,5 und eine volljährige Person 0,5). -/
example : teiler { erwachsene := 1, minderjaehrige := 0, besonders := 0 } = 10 := by decide

/-- Zwei Erwachsene und zwei Minderjährige: 0,5 + 2 · 0,5 + 2 · 0,3 = 2,1. -/
example : teiler { erwachsene := 2, minderjaehrige := 2, besonders := 0 } = 21 := by decide

/-- Der erste minderjährige Mensch mindert das Einkommen um 130,00 Euro. -/
example : freibetragMinderjaehrige 1 = 13000 := by decide

/-- Bis zur Untergrenze (1.217,96 Euro) gilt der volle Höchstbetrag, für eine Person 188,25 Euro (Gesetz). -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121796 = .volleFoerderung := by decide

/-- Ein Cent über der Untergrenze beginnt der anteilige Bereich. -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121797 = .anteilig := by decide

/-- Genau an der Obergrenze (1.414,00 Euro) ist die Obergrenze noch nicht überschritten, die Formel ergibt aber 0 Euro, und
damit wird nach § 5 Abs 2 nichts gewährt; ein Cent darüber ist die Obergrenze überschritten. -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 141400 = .anteilig := by decide
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 141401 = .ueberObergrenze := by decide
example : foerderungFloor gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 141400 = 0 ∧
    bemessungNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 141400 50000 = some false := by decide

/-- Unmögliche Haushalte geben kein Ergebnis. -/
example : bemessungNichtEntgegen gesetz { erwachsene := 0, minderjaehrige := 0, besonders := 0 } 0 50000 = none := by decide
example : bemessungNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 5 } 0 50000 = none := by decide

/-- Nicht-Leerheit: Bei einer Person mit 1.300 Euro Einkommen ergibt die Bemessung nach den Gesetzesbeträgen mehr als 10 Euro. -/
example : bemessungNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 50000 = some true := by decide

/-- Nicht-Leerheit der Gegenseite: Über der Obergrenze keine Förderung. -/
example : bemessungNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 50000 = some false := by decide

/-- § 5 Abs 2 und § 4 Abs 9: Die Förderung muss 10 Euro übersteigen und ist durch die Wohnungskosten begrenzt. Bei
Wohnungskosten von genau 10,00 Euro wird nichts gewährt, bei 10,01 Euro schon (volle Förderung, Einkommen unter der
Untergrenze). -/
example : bemessungNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 0 1000 = some false := by decide
example : bemessungNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 0 1001 = some true := by decide

/-! ## Sätze -/

/-- Ordnung der Lagen: 0 volle, 1 anteilige, 2 keine Förderung. -/
def Lage.rang : Lage → Nat
  | .volleFoerderung => 0
  | .anteilig => 1
  | .ueberObergrenze => 2

/-- Bei gleichem Haushalt und gleichen Grenzen verbessert ein höheres Einkommen die Lage nie (für jede Wahl der Grenzen). -/
theorem lage_monoton (g : Grenzen) (h : Haushalt) (a b : Nat) (hab : a ≤ b) :
    (lage g h a).rang ≤ (lage g h b).rang := by
  have hm : bemessbaresEinkommen h a * 10 ≤ bemessbaresEinkommen h b * 10 :=
    Nat.mul_le_mul_right 10 (Nat.sub_le_sub_right hab _)
  simp only [lage]
  repeat' split
  all_goals simp only [Lage.rang]
  all_goals omega

/-- Anwendung von `lage_monoton` (Grenzen des Gesetzes, 1.217,96 und 1.217,97 Euro): ein Cent mehr schiebt den Haushalt aus dem vollen in den anteiligen Bereich. -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121796 = .volleFoerderung ∧
    lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121797 = .anteilig := by decide

/-- Der Höchstbetrag des Gesetzes für eine Person: 188,25 Euro (zum Betrag der Verordnung siehe `StWUGDVO/Verordnung.lean`). -/
example : gesetz.hoechstbetrag 1 = 18825 := by decide
