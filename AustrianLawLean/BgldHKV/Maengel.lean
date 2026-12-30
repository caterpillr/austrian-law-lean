import AustrianLawLean.BgldHKV.Feuerungsanlagen

/-!
# Burgenländisches Heizungs- und Klimaanlagengesetz: Fristen für die Behebung von Mängeln, Benützungsverbot und Lärm

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20001217). Dokumentnummern in Klammern.

Zitate (wörtlich, gekürzt mit […]):
* **§ 32 Abs 1** (`LBG40023957`): „ist diese Feuerungsanlage oder das BHKW innerhalb von längstens acht Wochen ab dem Zeitpunkt der Feststellung dieses Mangels zu sanieren.“
* **§ 32 Abs 2**: „Andere als unter Abs. 1 fallende Mängel sind bei Feuerungsanlagen unter 1 MW Brennstoffwärmeleistung und Blockheizkraftwerken im Prüfbericht zu vermerken und innerhalb einer acht Wochen nicht überschreitenden Frist zu beheben.“
* **§ 32 Abs 4 Z 2**: „der Betreiberin oder dem Betreiber eine Nachfrist von bis zu vier Wochen zur Behebung des Mangels zu setzen“
* **§ 32 Abs 5a**: „Wurde der Mangel nicht binnen einer Frist von zwölf Wochen ab Einlangen der Verständigung gemäß Abs. 4 bei der Behörde behoben - wobei eine allfällige Nachfrist gemäß Abs. 4 Z 2 auf diese Frist anzurechnen ist und diese daher entsprechend kürzt […]“; der Bescheid setzt eine Frist von höchstens acht Wochen; bei Anlagen unter 100 kW verlängert sie sich „auf höchstens ein Jahr“ bzw. „auf höchstens drei Jahre“.
* **§ 32 Abs 5b**: „bei Anlagen mit einer Brennstoffwärmeleistung ab 100 kW die erforderlichen Maßnahmen so rasch zu setzen, dass die Emissionsgrenzwerte ohne vermeidbare Verzögerungen wieder eingehalten werden.“
* **§ 32 Abs 6**: „Ein Benützungsverbot ist hingegen - abgesehen von Fällen von Gefahr in Verzug - solange nicht auszusprechen, als die Heizsaison andauert.“
* **§ 35a Abs 4** (`LBG40023976`): „mit Bescheid eine Frist von längstens acht Wochen zu setzen. Dies gilt nicht für den Fall, dass die erhöhten Lärmemissionen von einer Wärmepumpe ausgehen, welche neben der Raumheizung auch für die Warmwasserbereitung genutzt wird.“
* **§ 35a Abs 6**: „um nicht mehr als 10%, hat die Behörde von einem Vorgehen nach Abs. 4 abzusehen.“
* **§ 36 Abs 1** (`LBG40023961`): „eine angemessene acht Wochen nicht überschreitende Frist für deren Behebung zu setzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung gilt seit dem 29. September 2021. Die frühere Fassung des § 32 (`LBG40020921`) gewährte bei nicht durch Wartung oder
Reparatur behebbaren Mängeln von vornherein bis zu zwei bzw. fünf Jahre und verlangte eine neuerliche Überprüfung binnen vier Wochen.
Für eine Feststellung vor dem 29. September 2021 antworten die Funktionen `none` oder `offen`.
Die Hemmung der Fristen im Frühjahr 2020 spielt damit keine Rolle: Kein Zeitraum aus 2020 wird beurteilt.

## Rechtsprechung

Wie in `Feuerungsanlagen`, abgefragt am 30. Dezember 2026: 0 Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* Die Wochenfristen sind Fristen zum Handeln: Fällt ihr Ende auf einen freien Tag, ist der Zeitraum bis zum verschobenen Tag `offen`.
* § 32 Abs 2: ‚unter 1 MW‘ gilt für Feuerungsanlagen, nicht für Blockheizkraftwerke.
* § 32 Abs 5a: Die Kürzung durch die Nachfrist zieht deren Dauer von den 84 Tagen ab.
* § 32 Abs 5a Z 2 lit b: Der Satz über das Ermessen steht in lit b und gilt nur für diesen Fall.
* § 35a Abs 6: Die 10 % sind die Überschreitung in Prozent, genau 10 % sind erfasst.

## Befunde

* **Ein Jahr oder drei Jahre hängen an der Überschreitung.** Bei Anlagen unter 100 kW, deren Mangel eine Erneuerung verlangt, ist die
  Höchstfrist drei Jahre, wenn die Emissionsgrenzwerte um höchstens 100 % und die Abgasverluste um höchstens 20 % überschritten sind,
  sonst ein Jahr, außer die Behörde erstreckt aus persönlichen Gründen (`bgldhkv_erneuerung_grenzen`). Ab 100 kW gibt es keine Höchstfrist,
  sondern das Gebot, so rasch wie möglich zu sanieren.
* **In der Heizsaison kein Verbot.** Ohne Gefahr im Verzug wird trotz versäumter Frist kein Benützungsverbot ausgesprochen, solange die
  Heizsaison dauert (`heizsaison_kein_verbot`).

## Nicht modelliert

* § 32 Abs 1 Satz 2 und 3 (Vermerk; Absehen von der Frist bei Weigerung), Abs 3 (Nachweis der Behebung), Abs 4 Z 1 und 3 (Aufforderung und
  Verständigung), Abs 5, 7, 8 und 9.
* § 35a Abs 1 bis 3, 5 und 7 und die Voraussetzungen des Bescheids nach Abs 4 (Ursache nicht feststellbar, Einhaltung nicht gewährleistet), § 36 Abs 2 (sinngemäße Anwendung des § 32).
* Die Frage, ob ein Mangel vorliegt, ob er durch Wartung oder Reparatur behebbar ist und was die Heizsaison ist (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 32 Abs 1, 2, 4, 5a, 5b, 6, 35a Abs 4 und 6, 36 Abs 1 Bgld. HKG | `bgldhkv_erneuerung_grenzen`, `sanierung_grenze`, `heizsaison_kein_verbot`

namespace AustrianLawLean.BgldHKV.Maengel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.BgldHKV.Feuerungsanlagen (fassungAb)

/-- Art des Mangels: nicht eingehaltene Emissionsgrenzwerte oder Abgasverluste (§ 32 Abs 1) oder ein anderer (§ 32 Abs 2). -/
inductive Mangel where
  | emission
  | anderer
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 2: höchste Sanierungsfrist in Tagen. `none`, wenn die Bestimmungen für diesen Mangel keine Frist nennen
(anderer Mangel an einer Feuerungsanlage ab 1 MW) oder die Feststellung vor dem 29. September 2021 liegt. Leistung in Watt. -/
def hoechstfristTage (m : Mangel) (bhkw : Bool) (brennstoffwaermeW : Nat) (feststellung : Datum) : Option Nat :=
  if Datum.lt feststellung fassungAb then none
  else match m with
    | .emission => some 56
    | .anderer => if bhkw || brennstoffwaermeW < 1000000 then some 56 else none

/-- § 32 Abs 1 und 2, § 36 Abs 1: Darf die oder der Prüfberechtigte bzw. die Behörde eine Frist von `tage` Tagen setzen? -/
def fristZulaessig (hoechstTage tage : Nat) : Bool := tage ≤ hoechstTage

/-- § 32 Abs 1 erster Satz: Wurde der Emissionsmangel am `tag` innerhalb von längstens acht Wochen ab der `feststellung` saniert? -/
def sanierungRechtzeitig (feststellung tag : Datum) : Wertung :=
  if Datum.lt feststellung fassungAb || Datum.lt tag feststellung then .offen
  else rechtzeitigMitOderOhneVerschiebung (feststellung.plusTage 56) tag

/-- § 32 Abs 4 Z 2: Die Nachfrist darf höchstens vier Wochen betragen. -/
def nachfristZulaessig (tage : Nat) : Bool := tage ≤ 28

/-- § 32 Abs 5a erster Satz: Ende der zwölf Wochen ab Einlangen der Verständigung bei der Behörde, um die Nachfrist gekürzt. `none` bei einer
unzulässigen Nachfrist oder einem Einlangen vor dem 29. September 2021. -/
def behoerdenfristEnde (einlangen : Datum) (nachfristTage : Nat) : Option Datum :=
  if Datum.lt einlangen fassungAb || !nachfristZulaessig nachfristTage then none
  else some (einlangen.plusTage (84 - nachfristTage))

/-- § 32 Abs 5a erster Satz: Muss die Behörde die Behebung mit Bescheid auftragen? Ein Grund genügt: nicht in der Frist behoben, kein
Konsens über die Behebung oder weiterhin ausdrückliche Weigerung. -/
def bescheidAuftragen (nichtBehoben keinKonsens weigerung : Wertung) : Wertung :=
  Wertung.oder nichtBehoben (Wertung.oder keinKonsens weigerung)

/-- Die Höchstfrist des Bescheids nach § 32 Abs 5a und 5b. -/
inductive Hoechstfrist where
  /-- § 32 Abs 5b: keine Höchstfrist in Wochen, sondern ohne vermeidbare Verzögerungen -/
  | ohneVermeidbareVerzoegerung
  | achtWochen
  | einJahr
  | dreiJahre
  /-- ein Jahr, nach Ermessen der Behörde bis drei Jahre (lit b) -/
  | einJahrErmessenDreiJahre
  | offen
  deriving DecidableEq, Repr

/-- Der Mangel, um dessen Frist es geht. -/
structure Bescheidlage where
  brennstoffwaermeW : Nat
  /-- durch Wartung oder Reparatur behebbar -/
  wartungOderReparatur : Bool
  /-- die Anlage oder ein wesentlicher Bauteil muss erneuert werden (Z 1) -/
  erneuerung : Bool
  /-- Überschreitung der Emissionsgrenzwerte in Prozent -/
  emissionUeberProzent : Nat
  /-- Überschreitung der Abgasverluste in Prozent -/
  abgasverlustUeberProzent : Nat
  /-- nachgewiesene, in der Person gelegene, besonders berücksichtigungswürdige Gründe (lit b) -/
  persoenlicheGruende : Wertung

/-- § 32 Abs 5a und 5b: Höchstfrist im Bescheid vom `stichtag`. Vor dem 29. September 2021 `offen` (andere Fassung). -/
def hoechstfrist (l : Bescheidlage) (stichtag : Datum) : Hoechstfrist :=
  if Datum.lt stichtag fassungAb then .offen
  else if 100000 ≤ l.brennstoffwaermeW then .ohneVermeidbareVerzoegerung
  else if l.wartungOderReparatur || !l.erneuerung then .achtWochen
  else if l.emissionUeberProzent ≤ 100 && l.abgasverlustUeberProzent ≤ 20 then .dreiJahre
  else match l.persoenlicheGruende with
    | .ja => .einJahrErmessenDreiJahre
    | .nein => .einJahr
    | .offen => .offen

/-- § 32 Abs 6: Verlangt die Versäumung der Frist nach Abs 5a jetzt ein Benützungsverbot? `nein`, wenn der Mangel beseitigt wurde; in der
Heizsaison nur bei Gefahr im Verzug. Vor dem 29. September 2021 `offen`. -/
def verbotNachAbsatz6 (nichtBeseitigt : Bool) (heizsaisonAndauert : Bool) (gefahrImVerzug : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen
  else if !nichtBeseitigt then .nein
  else if heizsaisonAndauert then gefahrImVerzug
  else .ja

/-- § 35a Abs 4: Höchstfrist in Tagen für Reparatur, Sanierung oder Stilllegung bei Lärm; `none` für eine Wärmepumpe, die auch das Warmwasser
bereitet. Vor dem 29. September 2021 gab es die Bestimmung nicht (`none`). -/
def laermFristTage (waermepumpeAuchWarmwasser : Bool) (bescheid : Datum) : Option Nat :=
  if Datum.lt bescheid fassungAb || waermepumpeAuchWarmwasser then none else some 56

/-- § 35a Abs 6: Hat die Behörde vom Vorgehen nach Abs 4 abzusehen? Beide Voraussetzungen: Maßnahmen nicht oder nur mit unverhältnismäßigem
Aufwand durchführbar (nachgewiesen) und Überschreitung um nicht mehr als 10 %. -/
def vomVorgehenAbzusehen (untunlich : Wertung) (ueberschreitungProzent : Nat) : Wertung :=
  if 10 < ueberschreitungProzent then .nein else untunlich

/-- Beispiel: ein Heizkessel mit 80 kW, der erneuert werden muss und die Grenzwerte knapp überschreitet. -/
def musterKessel : Bescheidlage := ⟨80000, false, true, 100, 20, .nein⟩

/-- Die Grenzen der Verlängerung: 100 % und 20 % gehören zu den drei Jahren; 101 % oder 21 % lassen nur ein Jahr (außer persönliche Gründe);
ab 100 kW gibt es keine Höchstfrist. -/
theorem bgldhkv_erneuerung_grenzen :
    hoechstfrist musterKessel ⟨2027, 1, 1⟩ = .dreiJahre ∧
    hoechstfrist { musterKessel with emissionUeberProzent := 101 } ⟨2027, 1, 1⟩ = .einJahr ∧
    hoechstfrist { musterKessel with abgasverlustUeberProzent := 21 } ⟨2027, 1, 1⟩ = .einJahr ∧
    hoechstfrist { musterKessel with emissionUeberProzent := 101, persoenlicheGruende := .ja } ⟨2027, 1, 1⟩ = .einJahrErmessenDreiJahre ∧
    hoechstfrist { musterKessel with emissionUeberProzent := 101, persoenlicheGruende := .offen } ⟨2027, 1, 1⟩ = .offen ∧
    hoechstfrist { musterKessel with erneuerung := false } ⟨2027, 1, 1⟩ = .achtWochen ∧
    hoechstfrist { musterKessel with wartungOderReparatur := true } ⟨2027, 1, 1⟩ = .achtWochen ∧
    hoechstfrist { musterKessel with brennstoffwaermeW := 99999 } ⟨2027, 1, 1⟩ = .dreiJahre ∧
    hoechstfrist { musterKessel with brennstoffwaermeW := 100000 } ⟨2027, 1, 1⟩ = .ohneVermeidbareVerzoegerung ∧
    hoechstfrist musterKessel ⟨2021, 9, 28⟩ = .offen := by decide

/-- Ab 100 kW ist die Höchstfrist nie in Wochen oder Jahren bemessen, was immer sonst vorliegt. -/
theorem ab_hundert_kw (l : Bescheidlage) (h : 100000 ≤ l.brennstoffwaermeW) :
    hoechstfrist l ⟨2027, 1, 1⟩ = .ohneVermeidbareVerzoegerung := by
  have hd : Datum.lt ⟨2027, 1, 1⟩ fassungAb = false := by decide
  unfold hoechstfrist
  simp [h, hd]

example : hoechstfrist { musterKessel with brennstoffwaermeW := 250000 } ⟨2027, 1, 1⟩ = .ohneVermeidbareVerzoegerung :=
  ab_hundert_kw _ (by decide)

/-- Acht Wochen ab 1. März 2027 (Montag) enden am 26. April; ein Tag später ist zu spät. -/
theorem sanierung_grenze :
    sanierungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    sanierungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    sanierungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    sanierungRechtzeitig ⟨2021, 9, 28⟩ ⟨2021, 10, 1⟩ = .offen ∧
    sanierungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 5, 3⟩ = .offen := by decide +kernel

/-- § 32 Abs 2: andere Mängel haben bei Feuerungsanlagen nur unter 1 MW eine Frist, bei Blockheizkraftwerken immer; ein Emissionsmangel immer. -/
theorem andere_maengel_grenze :
    hoechstfristTage .anderer false 999999 ⟨2027, 1, 1⟩ = some 56 ∧
    hoechstfristTage .anderer false 1000000 ⟨2027, 1, 1⟩ = none ∧
    hoechstfristTage .anderer true 1000000 ⟨2027, 1, 1⟩ = some 56 ∧
    hoechstfristTage .emission false 5000000 ⟨2027, 1, 1⟩ = some 56 ∧
    hoechstfristTage .emission false 20000 ⟨2021, 9, 28⟩ = none ∧
    fristZulaessig 56 56 = true ∧ fristZulaessig 56 57 = false := by decide

/-- § 32 Abs 5a: ohne Nachfrist zwölf Wochen, mit vier Wochen Nachfrist acht; 29 Tage Nachfrist sind unzulässig. -/
theorem behoerdenfrist_grenzen :
    behoerdenfristEnde ⟨2027, 3, 1⟩ 0 = some ⟨2027, 5, 24⟩ ∧
    behoerdenfristEnde ⟨2027, 3, 1⟩ 28 = some ⟨2027, 4, 26⟩ ∧
    behoerdenfristEnde ⟨2027, 3, 1⟩ 29 = none ∧
    behoerdenfristEnde ⟨2021, 9, 28⟩ 0 = none ∧
    nachfristZulaessig 28 = true := by decide +kernel

example : bescheidAuftragen .nein .nein .nein = .nein ∧ bescheidAuftragen .nein .ja .nein = .ja ∧
    bescheidAuftragen .offen .nein .nein = .offen := by decide

/-- In der Heizsaison gibt es ohne Gefahr im Verzug kein Verbot, danach schon. -/
theorem heizsaison_kein_verbot :
    verbotNachAbsatz6 true true .nein ⟨2027, 1, 1⟩ = .nein ∧
    verbotNachAbsatz6 true true .ja ⟨2027, 1, 1⟩ = .ja ∧
    verbotNachAbsatz6 true false .nein ⟨2027, 1, 1⟩ = .ja ∧
    verbotNachAbsatz6 false false .ja ⟨2027, 1, 1⟩ = .nein ∧
    verbotNachAbsatz6 true true .offen ⟨2027, 1, 1⟩ = .offen ∧
    verbotNachAbsatz6 true false .nein ⟨2021, 9, 28⟩ = .offen := by decide

/-- § 35a Abs 4 und 6: acht Wochen, nicht für die Wärmepumpe mit Warmwasser; bis 10 % Überschreitung bei Untunlichkeit kein Vorgehen. -/
theorem bgldhkv_laerm_grenzen :
    laermFristTage false ⟨2027, 1, 1⟩ = some 56 ∧
    laermFristTage true ⟨2027, 1, 1⟩ = none ∧
    laermFristTage false ⟨2021, 9, 28⟩ = none ∧
    vomVorgehenAbzusehen .ja 10 = .ja ∧
    vomVorgehenAbzusehen .ja 11 = .nein ∧
    vomVorgehenAbzusehen .nein 5 = .nein ∧
    vomVorgehenAbzusehen .offen 5 = .offen := by decide

end AustrianLawLean.BgldHKV.Maengel
