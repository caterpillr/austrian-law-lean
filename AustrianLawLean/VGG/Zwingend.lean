import AustrianLawLean.VGG.Geltungsbereich

/-!
# Verbrauchergewährleistung: zwingendes Recht (§ 3 VGG, § 9 KSchG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Verbrauchergewährleistungsgesetz (VGG,
Gesetzesnummer `20011654`) § 3 (`NOR40237864`), Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`) § 9
(`NOR40237225`). Beide sind seit 1. Jänner 2022 in Kraft und unverändert; eine kundgemachte künftige Fassung gibt es
nicht (Stichtag 1. Jänner 2028). Zur Verkürzung der Frist für Gebrauchtwaren siehe `Frist.verkuerzungWirksam`
(§ 10 Abs 4 VGG).

Zitate:
* **§ 3 VGG:** „Vereinbarungen, die zum Nachteil des Verbrauchers von den Bestimmungen dieses Bundesgesetzes abweichen,
  sind unwirksam, es sei denn, die Vereinbarung wird erst geschlossen, nachdem der Verbraucher den Unternehmer vom Mangel
  verständigt hat.“
* **§ 9 KSchG:** „Gewährleistungsrechte des Verbrauchers können vor Kenntnis des Mangels nicht ausgeschlossen oder
  eingeschränkt werden; beim Kauf von Waren sowie bei der Bereitstellung digitaler Leistungen ist das
  Verbrauchergewährleistungsgesetz zu beachten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "KSchG §9" --gericht Justiz --text` (17 Treffer, gezeigt 10).
* **OGH RS0122042** (`ECLI:AT:OGH0002:2007:RS0122042`): „Das Verbot des Gewährleistungsausschlusses darf nicht durch
  einschränkende Leistungsbeschreibungen umgangen werden.“ Im Modell zählt eine solche Umgehung als nachteilige
  Abweichung (Eingabe nachteilig).
* **OGH RS0134610** (`ECLI:AT:OGH0002:2023:RS0134610`, 5Ob167/23d): „Die in einem Kaufvertrag zwischen einem Bauträger
  und einem Verbraucher vereinbarte Verpflichtung zur Durchführung eines Schiedsgutachterverfahrens zur Feststellung
  von Mängeln schränkt die Gewährleistungsansprüche des Verbrauchers iSd § 9 Abs 1 KSchG unzulässig ein.“

## Befunde

* **Der Zeitpunkt entscheidet, und zwar je nach Gesetz anders (`vgg_strenger_als_kschg`):** Nach § 3 VGG ist eine
  nachteilige Vereinbarung nur wirksam, wenn sie nach der Verständigung des Unternehmers vom Mangel geschlossen wird; nach
  § 9 KSchG schon nach der Kenntnis des Mangels. Weiß der Verbraucher vom Mangel und hat den Unternehmer noch nicht
  verständigt, ist bei einer Ware ein Verzicht unwirksam, bei einer anderen Sache (etwa einem Haus) wirksam.
* **Nach der Verständigung ist alles verhandelbar (`nach_verstaendigung_wirksam`):** Ein Vergleich über die
  Gewährleistung nach der Mängelanzeige ist wirksam, auch wenn er nachteilig ist.
* **Ohne Nachteil keine Unwirksamkeit (`ohne_nachteil_wirksam`).**
* **Ausgewiesen:** `vgg_strenger_als_kschg`, `nach_verstaendigung_wirksam`, `ohne_nachteil_wirksam` und
  `warenkauf_vor_verstaendigung_unwirksam` entfalten nur `beurteile`; die Rechtsaussage steckt in dieser Entscheidungsfunktion
  (und in den Eingaben „nachteilig“ und „Zeitpunkt“). Dieselbe Regel des § 9 KSchG steht als `KSchG.Geltungsbereich.ausschlussUnwirksam`;
  beide stimmen überein.

## Nicht modelliert

* Ob eine Vereinbarung „zum Nachteil“ abweicht und ob eine Leistungsbeschreibung eine Umgehung ist: Eingabe.
* Wirksamkeit im Unternehmergeschäft (ABGB § 933 Abs 4, § 879 ABGB); ob § 7 VGG zwischen Unternehmern zwingend ist.
* Verbandsklage und Klauselkontrolle (KSchG § 6, § 28).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VGG.Zwingend

open Geltungsbereich (Anwendung)

/-- Wann die abweichende Vereinbarung geschlossen wird, gemessen an Kenntnis und Verständigung. -/
inductive Zeitpunkt where
  /-- Vor Kenntnis des Mangels. -/
  | vorKenntnis
  /-- Nach Kenntnis des Mangels, aber vor der Verständigung des Unternehmers. -/
  | nachKenntnisVorVerstaendigung
  /-- Nachdem der Verbraucher den Unternehmer vom Mangel verständigt hat. -/
  | nachVerstaendigung
  deriving DecidableEq, Repr

/-- Beurteilung einer abweichenden Vereinbarung über die Gewährleistung. -/
inductive Wirksamkeit where
  /-- Wirksam. -/
  | wirksam
  /-- Unwirksam nach § 3 VGG. -/
  | unwirksamNachVGG3
  /-- Unwirksam nach § 9 KSchG. -/
  | unwirksamNachKSchG9
  /-- Kein Verbrauchergeschäft: weder § 3 VGG noch § 9 KSchG; Wirksamkeit nach dem ABGB, nicht modelliert. -/
  | keinVerbraucherschutz
  deriving DecidableEq, Repr

/-- Wirksamkeit einer abweichenden Vereinbarung (§ 3 VGG, § 9 KSchG). Bei Waren und digitalen Leistungen
    (`Anwendung.warenkauf`, `Anwendung.digitaleLeistung`) gilt § 3 VGG: wirksam nur nach der Verständigung. Bei anderen
    Sachen im Verbrauchergeschäft gilt § 9 KSchG: unwirksam vor Kenntnis des Mangels. -/
def beurteile (a : Anwendung) (verbrauchergeschaeft nachteilig : Bool) (z : Zeitpunkt) : Wirksamkeit :=
  if !verbrauchergeschaeft then .keinVerbraucherschutz
  else if !nachteilig then .wirksam
  else
    match a with
    | .warenkauf | .digitaleLeistung =>
      if z = .nachVerstaendigung then .wirksam else .unwirksamNachVGG3
    | _ => if z = .vorKenntnis then .unwirksamNachKSchG9 else .wirksam

/-- Befund (§ 3 VGG gegen § 9 KSchG): Zwischen Kenntnis und Verständigung ist eine nachteilige Vereinbarung bei einer
    Ware unwirksam, bei einer anderen Sache wirksam; vor der Kenntnis ist sie in beiden Fällen unwirksam. -/
theorem vgg_strenger_als_kschg :
    beurteile .warenkauf true true .nachKenntnisVorVerstaendigung = .unwirksamNachVGG3 ∧
    beurteile .nichtAnwendbar true true .nachKenntnisVorVerstaendigung = .wirksam ∧
    beurteile .warenkauf true true .vorKenntnis = .unwirksamNachVGG3 ∧
    beurteile .nichtAnwendbar true true .vorKenntnis = .unwirksamNachKSchG9 := by
  decide

/-- Befund (§ 3 VGG, § 9 KSchG): Nach der Verständigung des Unternehmers vom Mangel ist im Verbrauchergeschäft jede
    Vereinbarung wirksam. -/
theorem nach_verstaendigung_wirksam (a : Anwendung) (n : Bool) :
    beurteile a true n .nachVerstaendigung = .wirksam := by
  cases a <;> cases n <;> simp [beurteile]

/-- Befund: Ohne Nachteil für den Verbraucher ist jede Vereinbarung wirksam (im Verbrauchergeschäft). -/
theorem ohne_nachteil_wirksam (a : Anwendung) (z : Zeitpunkt) : beurteile a true false z = .wirksam := by
  cases a <;> simp [beurteile]

/-- Befund: Beim Warenkauf gibt es nie ein Wirksamwerden vor der Mängelanzeige: ein vorab vereinbarter nachteiliger
    Gewährleistungsausschluss (etwa ‚Gewährleistung ausgeschlossen‘ im Kaufvertrag) ist unwirksam, auch wenn der Käufer
    den Mangel schon kannte. -/
theorem warenkauf_vor_verstaendigung_unwirksam (z : Zeitpunkt) (h : z ≠ .nachVerstaendigung) :
    beurteile .warenkauf true true z = .unwirksamNachVGG3 := by
  simp [beurteile, h]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Jeder Ausgang von `VGG.Zwingend.beurteile` kommt vor. -/
theorem beispiele_beurteile :
    beurteile .warenkauf true true .vorKenntnis = .unwirksamNachVGG3 ∧
    beurteile .nichtAnwendbar true true .vorKenntnis = .unwirksamNachKSchG9 ∧
    beurteile .warenkauf true true .nachVerstaendigung = .wirksam ∧
    beurteile .warenkauf false true .vorKenntnis = .keinVerbraucherschutz := by
  decide

end AustrianLawLean.VGG.Zwingend
