import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NRWO.Wahlrecht

/-!
# Recht auf freie Wahlen (Art 3 des 1. Zusatzprotokolls zur EMRK)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. 1. Zusatzprotokoll zur Konvention zum Schutze der Menschenrechte und Grundfreiheiten
(Gesetzesnummer 10000309): Art 3 `NOR12016952`; zum Rang (§ 0 der Konvention `NOR40233921`): „1. Verfassungsbestimmung: Die Europäische
Menschenrechtskonvention und das 1. Zusatzprotokoll sind gemäß BVG BGBl. Nr. 59/1964 mit Verfassungsrang ausgestattet.“

* **Art 3 des 1. ZP:** „Artikel 3 – Recht auf freie Wahlen Die Hohen Vertragschließenden Teile verpflichten sich, in angemessenen Zeitabständen freie
  und geheime Wahlen unter Bedingungen abzuhalten, die die freie Äußerung der Meinung des Volkes bei der Wahl der gesetzgebenden Organe
  gewährleisten.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "EMRK 1. ZP Art3" --gericht Vfgh --text`, 11 Treffer, die ersten zehn Rechtssätze gelesen):

* **VfGH WI6/2016** (1. 7. 2016, ECLI:AT:VFGH:2016:WI6.2016), im Wortlaut: „Keine Anwendbarkeit des Art3 des 1. ZPEMRK auf die
  Bundespräsidentenwahl. Wahlen zu einem Staatsoberhaupt fallen von vornherein nicht unter Art3 des 1. ZPEMRK. Der Bundespräsident wirkt zwar durch
  die Beurkundung des verfassungsmäßigen Zustandekommens der Bundesgesetze am Gesetzgebungsverfahren mit, dadurch wird er aber nicht zu einem
  gesetzgebenden Organ iSv Art3 des 1. ZPEMRK.“ Das trägt: Bundespräsident `nein` (`Organ.gesetzgebend`).
* **VfGH G319/2018 ua** (28. 2. 2019, ECLI:AT:VFGH:2019:G319.2018), im Wortlaut: „Kein Verstoß der angefochtenen Wortfolgen gegen Art3 des 1. ZPEMRK: Der
  VfGH erachtete in VfSlg 20135/2017 die Regelungen des §22 NRWO bzw des §3 EuWEG, jeweils idF BGBl I 43/2011, … unter Zugrundelegung der Rsp
  des EGMR und des EuGH als innerhalb des dem Gesetzgeber bei Einschränkungen des Wahlrechtes zustehenden (weiten) rechtspolitischen
  Gestaltungsspielraums liegend.“ Der VfGH prüft hier den Ausschluss vom Wahlrecht nach § 22 NRWO (Nationalratswahl) am Art 3; das trägt, dass die
  Nationalratswahl unter Art 3 fällt (`Organ.nationalrat`: `ja`, **Lesart** aus dieser Prüfung) und dass Einschränkungen des Wahlrechts am
  „weiten rechtspolitischen Gestaltungsspielraum“ gemessen werden (`Sachverhalt.gestaltungsspielraum`). **VfGH WIV4/2016 ua** (2. 3. 2017,
  ECLI:AT:VFGH:2017:WIV4.2016, VfSlg 20135/2017): das Gesetz „nimmt eine Abstufung vor, die auf die Art und Schwere der begangenen Straftat und das
  Verhalten des Täters Bedacht nimmt“.
* Die Altersgrenze (16 Jahre) und die Staatsbürgerschaft als Voraussetzung (§ 21 NRWO) sind in den gelesenen Rechtssätzen **nicht** am Art 3 geprüft;
  das Modell behandelt sie nicht als Einschränkung im Sinn dieses Moduls (`Wahlen.eingeschraenktDurchAusschluss`).

EGMR-Entscheidungen sind über `ris.py` nicht abrufbar und nicht vorausgesetzt (die Rechtssätze verweisen auf EGMR *Frodl* und *Scoppola (Nr 3)*, hier
nicht gelesen).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Tatsache: Wahl welches Organs, ob das Wahlrecht eingeschränkt wird. Wertungen (Voreinstellung `offen`): ob ein sonstiges Organ ein „gesetzgebendes
Organ“ ist (`Organ.sonstiges`), ob die Einschränkung im weiten Gestaltungsspielraum liegt (`gestaltungsspielraum`). Das Ergebnis hat den Ausgang
`Ergebnis.offen`; `nichtBetroffen` ist weder „zulässig“ noch „unzulässig“ (andere Normen gelten, etwa der Gleichheitssatz in `BVG/Gleichheit.lean`).

## Befunde

* **Bundespräsident und Art 3 (`bundespraesident_nicht_betroffen`):** Die Wahl des Bundespräsidenten ist von Art 3 des 1. ZP nicht erfasst; das sagt
  nichts über andere Maßstäbe (WI6/2016 prüft sie an den Wahlgrundsätzen des B-VG).
* **Anschluss an die NRWO (`ausschluss_ist_eingriff`):** Ein Staatsbürger ab 16 Jahren, der nach `NRWO.Wahlrecht.wahlberechtigt` nicht wählen darf, ist
  genau dann ausgeschlossen im Sinn des § 22 NRWO (`ausgeschlossen`); nur dieser Fall ist hier eine Einschränkung am Maßstab des Art 3 (G319/2018).
* **Ohne Einschränkung nichts zu prüfen (`ohne_einschraenkung_nichtBetroffen`).**
* **Offen bleibt offen (`gestaltungsspielraum_offen`):** Ist das Organ gesetzgebend und das Wahlrecht eingeschränkt, entscheidet allein die Wertung
  `gestaltungsspielraum`; ist sie `offen`, ist das Ergebnis `offen`.
* **Eine getroffene Entscheidung kippt nicht (`pruefe_bestimmt_bleibt`).**

## Nicht modelliert

* „In angemessenen Zeitabständen“, „frei und geheim“ (die Wahlgrundsätze selbst), der Maßstab des Gestaltungsspielraums im Einzelnen (Art und Schwere
  der Straftat, Dauer des Entzugs), Landtags- und Gemeinderatswahlen (als `Organ.sonstiges` vom Aufrufer zu werten), das passive Wahlrecht
  im Einzelnen (`NRWO.Wahlrecht.waehlbar`), das EU-Wahlrecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Wahlen

open Grundlagen.Wertung

/-- Die Wahl, um die es geht. -/
inductive Organ where
  /-- Nationalrat: ein gesetzgebendes Organ (Lesart aus der Prüfung des § 22 NRWO am Art 3 in G319/2018). -/
  | nationalrat
  /-- Bundespräsident: nach WI6/2016 kein gesetzgebendes Organ im Sinn des Art 3. -/
  | bundespraesident
  /-- Ein anderes Organ; ob es „gesetzgebend“ ist, ist eine Wertung (Landtage, Gemeinderäte, Europäisches Parlament, …). -/
  | sonstiges (gesetzgebend : Wertung)
  deriving DecidableEq, Repr

/-- Ist das Organ ein „gesetzgebendes Organ“ im Sinn des Art 3 des 1. ZP? -/
def Organ.gesetzgebend : Organ → Wertung
  | .nationalrat => .ja
  | .bundespraesident => .nein
  | .sonstiges w => w

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Art 3 ist nicht der Maßstab: kein gesetzgebendes Organ oder keine Einschränkung. Weder „zulässig“ noch „unzulässig“. -/
  | nichtBetroffen
  /-- Die Einschränkung liegt im weiten rechtspolitischen Gestaltungsspielraum: keine Verletzung des Art 3 (G319/2018). -/
  | imGestaltungsspielraum
  /-- Die Einschränkung geht über den Gestaltungsspielraum hinaus: Verletzung des Art 3. -/
  | ueberschritten
  /-- Nicht entschieden; nie wie „zulässig“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. -/
structure Sachverhalt where
  organ : Organ
  /-- Wird das Wahlrecht (aktiv oder passiv) durch die Regelung eingeschränkt (Tatsache)? -/
  eingeschraenkt : Bool
  /-- Liegt die Einschränkung im „weiten rechtspolitischen Gestaltungsspielraum“ (Wertung)? -/
  gestaltungsspielraum : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 3 des 1. ZP. **Reihenfolge:** Ist das Organ nicht gesetzgebend (`nein`) oder wird nicht eingeschränkt, ist Art 3 nicht der Maßstab, auch wenn
    die andere Wertung offen ist. Ist das Organ offen, ist das Ergebnis offen. Sonst entscheidet der Gestaltungsspielraum. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.eingeschraenkt = false then .nichtBetroffen
  else match s.organ.gesetzgebend with
    | .nein => .nichtBetroffen
    | .offen => .offen
    | .ja => match s.gestaltungsspielraum with
      | .ja => .imGestaltungsspielraum
      | .nein => .ueberschritten
      | .offen => .offen

theorem bundespraesident_nicht_betroffen (e : Bool) (w : Wertung) :
    pruefe { organ := .bundespraesident, eingeschraenkt := e, gestaltungsspielraum := w } = .nichtBetroffen := by
  cases e <;> simp [pruefe, Organ.gesetzgebend]

theorem ohne_einschraenkung_nichtBetroffen (o : Organ) (w : Wertung) :
    pruefe { organ := o, eingeschraenkt := false, gestaltungsspielraum := w } = .nichtBetroffen := by
  simp [pruefe]

/-- Ist das Organ gesetzgebend (`ja`) und das Wahlrecht eingeschränkt, entscheidet allein die Wertung. -/
theorem gestaltungsspielraum_offen (o : Organ) (h : o.gesetzgebend = .ja) :
    pruefe { organ := o, eingeschraenkt := true, gestaltungsspielraum := .offen } = .offen := by
  simp [pruefe, h]

/-- Ein Staatsbürger ab 16, der nach `NRWO.Wahlrecht.wahlberechtigt` nicht wahlberechtigt ist, ist ausgeschlossen (§ 22 NRWO). -/
def eingeschraenktDurchAusschluss (p : NRWO.Wahlrecht.Person) : Bool :=
  p.staatsbuergerAmStichtag && 16 ≤ p.alterAmWahltag && p.ausgeschlossen

/-- **Anschluss an die NRWO:** Für Staatsbürger ab 16 gilt: nicht wahlberechtigt genau dann, wenn ausgeschlossen. -/
theorem ausschluss_ist_eingriff (p : NRWO.Wahlrecht.Person) (hs : p.staatsbuergerAmStichtag = true) (ha : 16 ≤ p.alterAmWahltag) :
    NRWO.Wahlrecht.wahlberechtigt p = false ↔ eingeschraenktDurchAusschluss p = true := by
  simp [NRWO.Wahlrecht.wahlberechtigt, eingeschraenktDurchAusschluss, hs, ha]

/-- Der Sachverhalt der Nationalratswahl aus einer Person der NRWO und der Wertung zum Gestaltungsspielraum. -/
def nationalrat (p : NRWO.Wahlrecht.Person) (spielraum : Wertung := .offen) : Sachverhalt :=
  { organ := .nationalrat, eingeschraenkt := eingeschraenktDurchAusschluss p, gestaltungsspielraum := spielraum }

/-- Nicht-Leerheit: jeder Ausgang erreichbar. -/
example :
    pruefe (nationalrat ⟨true, 30, true⟩ .ja) = .imGestaltungsspielraum ∧
    pruefe (nationalrat ⟨true, 30, true⟩ .nein) = .ueberschritten ∧
    pruefe (nationalrat ⟨true, 30, true⟩) = .offen ∧
    pruefe (nationalrat ⟨true, 30, false⟩ .nein) = .nichtBetroffen ∧
    pruefe { organ := .sonstiges .offen, eingeschraenkt := true, gestaltungsspielraum := .ja } = .offen := by decide

/-- Eine Verfeinerung der Wertungen (Organ-Tatsache gleich). -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  s.eingeschraenkt = s'.eingeschraenkt ∧ Wertung.Verfeinert s.gestaltungsspielraum s'.gestaltungsspielraum ∧
  (match s.organ, s'.organ with
   | .nationalrat, .nationalrat => True
   | .bundespraesident, .bundespraesident => True
   | .sonstiges w, .sonstiges w' => Wertung.Verfeinert w w'
   | _, _ => False)

/-- **Eine getroffene Entscheidung kippt nie.** -/
theorem pruefe_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s') (hb : pruefe s ≠ .offen) : pruefe s' = pruefe s := by
  obtain ⟨o, e, g⟩ := s
  obtain ⟨o', e', g'⟩ := s'
  obtain ⟨h1, h2, h3⟩ := h
  simp only at h1 h2 h3
  subst h1
  unfold Wertung.Verfeinert at h2
  rcases o with _ | _ | w <;> rcases o' with _ | _ | w' <;> simp only [] at h3 <;>
    first | (unfold Wertung.Verfeinert at h3; cases w <;> cases w' <;> simp at h3 <;> cases e <;> cases g <;> cases g' <;> simp at h2 <;>
              simp_all [pruefe, Organ.gesetzgebend]) |
            (cases e <;> cases g <;> cases g' <;> simp at h2 <;> simp_all [pruefe, Organ.gesetzgebend])

end AustrianLawLean.EMRK.Wahlen
