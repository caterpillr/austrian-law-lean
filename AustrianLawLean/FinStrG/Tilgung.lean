import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tilgung, Gnade und Finanzstrafregister (§§ 186, 187, 194a bis 194e FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 186 `NOR40161310`, § 187 `NOR40144955`, § 194a `NOR40218787`, § 194b `NOR40123261`, § 194c `NOR40202641`, § 194d `NOR40202642`, § 194e `NOR40202643`.

* **§ 186 Abs 1:** Bestrafungen durch Finanzstrafbehörden, Bundesfinanzgericht und Verwaltungsgerichtshof „gelten mit Ablauf der im Abs. 3 genannten Fristen als getilgt“.
* **§ 186 Abs 2:** Getilgte Bestrafungen „dürfen bei der Strafbemessung nicht berücksichtigt und in Auskünfte an Gerichte oder andere Behörden nicht aufgenommen werden“. Der Bestrafte muss sie „auf Befragen vor Gericht oder einer anderen Behörde“ nicht angeben.
* **§ 186 Abs 3:** Die Frist beginnt, „sobald die Strafen vollzogen oder nachgesehen worden sind oder die Vollstreckbarkeit verjährt ist“. „Sie beträgt drei Jahre bei Bestrafungen wegen Finanzordnungswidrigkeiten und fünf Jahre bei Bestrafungen wegen aller übrigen Finanzvergehen.“
* **§ 186 Abs 4:** Wird jemand neu bestraft, „bevor eine oder mehrere frühere Bestrafungen wegen Finanzvergehen getilgt sind, so tritt die Tilgung aller Bestrafungen nur gemeinsam und zwar erst mit dem Ablauf der Tilgungsfrist ein, die am spätesten endet“.
* **§ 187 Abs 1:** „Bei Vorliegen berücksichtigungswürdiger Umstände kann das Bundesministerium für Finanzen über Ansuchen des Bestraften durch die Finanzstrafbehörden verhängte Strafen ganz oder teilweise nachsehen oder Freiheitsstrafen in Geldstrafen umwandeln“ und Verfallenes freigeben.
* **§ 187 Abs 2 und 3:** Nachsicht von „durch das Bundesfinanzgericht oder den Verwaltungsgerichtshof verhängten Strafen steht nur dem Bundespräsidenten“ zu. Ansuchen sind „beim Bundesministerium für Finanzen einzubringen“. „Ein Recht auf gnadenweise Nachsicht besteht nicht.“
* **§ 194c Abs 2:** Daten sind „spätestens zwei Jahre nach rechtskräftiger Einstellung des Strafverfahrens, nach Eintritt der Tilgung oder nach Kenntnis des Todes des Beschuldigten zu löschen“, unzulässig aufgenommene „unverzüglich“.
* **§ 194d Abs 1:** Auskünfte „für finanzstrafrechtliche Zwecke“ erhalten die Finanzstrafbehörden, Strafgerichte, Staatsanwaltschaften, das Bundesfinanzgericht und das Bundesministerium für Finanzen; über getilgte Bestrafungen „Nur“ „den Finanzstrafbehörden, dem Bundesfinanzgericht und dem Bundesministerium für Finanzen“.
* **§ 194d Abs 2:** Andere inländische Stellen erhalten Auskunft „über rechtskräftige, noch nicht getilgte Bestrafungen“, „sofern eine gesetzliche Verpflichtung zur Auskunftserteilung besteht oder die Stellen Gesetze zu vollziehen haben, die an eine Bestrafung wegen eines Finanzvergehens Rechtsfolgen knüpfen“; ausländische „nur insoweit“, „als diesen Stellen Amtshilfe gewährt werden kann“.

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 186 (0/2/0), § 187 (82/0/0), §§ 194a bis 194e je 0/0/0. Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze, bei § 187 die zu den ersten 40 Dokumenten. Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0076122:** Nach der Tilgung ist die Vorstrafe »weder erschwerend noch hindert sie die Annahme eines untadeligen Wandels«. **OGH RS0086737:** Auch die Folgen für die gerichtliche Zuständigkeit nach § 53 erlöschen; maßgebend ist »der Zeitpunkt der Entscheidung«.
* **VwGH 97/15/0042** (X02 bis X04): Ob berücksichtigungswürdige Umstände vorliegen, ist »keine Frage des Ermessens, sondern der objektiven Sachverhaltsermittlung«; fehlen sie, ist das Gesuch »als unbegründet« abzuweisen. Der Bestrafte muss sie selbst behaupten. Erst danach beginnt das Ermessen.
* **VwGH 2010/16/0044** (X02, X03): Berücksichtigungswürdig sind »alle Gründe, die eine mildere Beurteilung der Tat erlauben«; der Gnadenweg darf die Wiederaufnahme »nicht ersetzen oder vorwegnehmen«; das Ermessen ist besonders weit.
* **VwGH 99/13/0046** (X04, X05): Dass jemand die Geldstrafe »nicht bezahlen kann« und deshalb in Haft muss, ist »für sich allein« kein Gnadengrund; der Gesundheitszustand gehört in das Verfahren nach § 176.
* **VwGH 95/16/0151** (X01): Auch Gnadenentscheidungen sind zu begründen, soweit das für die Prüfung nötig ist.

**Materialien** (Auslegungshilfe): ErläutRV 2007 BlgNR XXIV. GP, Zu Z 58: Der Bundespräsident soll zuständig sein, wenn das Bundesfinanzgericht oder der Verwaltungsgerichtshof ‚die letzte Entscheidung im Finanzstrafverfahren getroffen haben‘. ErläutRV 874 BlgNR XXIV. GP, Zu Z 54: Seit 2011 sind auch laufende Verfahren wegen Finanzordnungswidrigkeiten für andere Finanzstrafbehörden sichtbar.

## Befunde

* **Eine neue Strafe hält die alte am Leben** (`neue_strafe_verbindet`): Schon eine kleine Strafe am letzten Tag der Frist schiebt die Tilgung aller hinaus, eine am Tag danach nicht (`tilgung_beispiele`).
* **Wer nicht zahlt, bei dem beginnt die Frist nicht** (`ohne_vollzug_keine_tilgung`), erst wenn die Vollstreckbarkeit verjährt.
* **Finanzstrafbehörden sehen getilgte Strafen noch bis zu zwei Jahre, dürfen sie aber nicht mehr verwerten:** § 194d Abs 1 Satz 2 erlaubt die Auskunft, § 186 Abs 2 verbietet die Berücksichtigung. Strafgerichte und Staatsanwaltschaften erfahren sie nicht.
* **Die Frist ist kürzer als im Strafregister der Gerichte:** Finanzordnungswidrigkeiten sind nach drei Jahren getilgt, nach § 3 Abs 1 TilgG dauert es bei einer einzigen gerichtlichen Verurteilung mindestens fünf, außer bei Jugendstraftaten nach §§ 12 und 13 JGG (drei; `TilgG.Tilgungsfrist`).

## Auslegung

* **Strafe der Behörde, die das Bundesfinanzgericht bestätigt hat:** Lesart 1 (Wortlaut): Verhängt hat sie die Finanzstrafbehörde, zuständig bleibt das Ministerium. Lesart 2 (Materialien): Es zählt, wer zuletzt entschieden hat, also der Bundespräsident. `offen`; das Ansuchen geht in beiden Fällen an das Ministerium.
* **Umwandlung und Freigabe bei Strafen des Gerichts:** Abs 2 nennt nur die Nachsicht; ob der Bundespräsident auch umwandeln oder Verfallenes freigeben kann, richtet sich nach Art 65 Abs 2 lit c B-VG: `offen`.
* **Gerichtliche Vorstrafen wegen Finanzvergehen:** Abs 4 spricht von „Bestrafungen wegen Finanzvergehen“. Lesart 1: Nur die in Abs 1 genannten zählen, für Urteile gilt das Tilgungsgesetz. Lesart 2: Auch ein Urteil hält die Tilgung auf. Die Funktionen nehmen nur Bestrafungen nach Abs 1; ob ein Urteil dazugehört, entscheidet der Aufrufer.
* **Ende an einem freien Tag:** Lesart 1: Die Tilgungsfrist verlängert sich nicht bis zum nächsten Werktag; sie ist keine Frist für eine Handlung. Lesart 2: § 108 Abs 3 BAO gilt über § 56 Abs 2 auch hier. Die Funktionen nennen den Tag ohne Verschiebung; dazwischen ist `getilgt` `offen`, und `tilgungsenden` ist `none`, wenn gerade dann eine neue Strafe rechtskräftig wird. Bei der Löschung im Register (`loeschung`) ist ebenso nur der Tag ohne Verschiebung genannt; für die Höchstfrist von zwei Jahren stellt sich dieselbe Frage.
* **Auskunft an Stellen, die § 194d nicht nennt:** `keineGrundlage` sagt nur, dass § 194d sie nicht anordnet; ob ein anderes Gesetz sie verlangt, bleibt offen. Das gilt auch, wenn eine der in Abs 1 genannten Stellen die Auskunft für andere Zwecke will; ob sie dann eine „andere“ Stelle nach Abs 2 ist, sagt das Gesetz nicht. Getilgte Bestrafungen sind für solche Zwecke verboten (§ 186 Abs 2).

## Zeitlicher Bereich

* Tilgung: § 186 Abs 2 bis 4 seit 1. Jänner 1976; Strafen des Bundesfinanzgerichts und des Verwaltungsgerichtshofs sind seit 1. März 2014 ausdrücklich genannt (davor `NOR12043216`). Für ein Fristende vor dem Jahr 2000 kennt das Modell die freien Tage nicht; dort ist der Monat danach `offen`.
* Gnade: seit 1. Jänner 2014, davor `none` (`NOR12043217`).
* Auskünfte: seit 1. März 2014 (`NOR40161311`), davor `none`; die Fassung seit 25. Mai 2018 änderte nur Abs 3.
* Das Register führt seit 2021 das Amt für Betrugsbekämpfung (§ 194a), davor ein bestimmtes Finanzamt.

## Nicht modelliert

* Welche Rechtsfolgen mit der Tilgung erlöschen und wo Gesetze anderes bestimmen (§ 186 Abs 1 Satz 2), denn beides steht in anderen Gesetzen; die Folge für den Rückfall steht in `Qualifikation`.
* Welche Daten das Register enthält und wer sie übermittelt (§ 194b), die Berichtigung (§ 194c Abs 1; `Datenschutz.berichtigung`), der technische Betrieb (§ 194e).
* Das Auskunftsrecht des Betroffenen (§ 194d Abs 3): auf begründeten Antrag; eine Ablehnung ist schriftlich zu begründen, ergeht nicht als Bescheid und muss auf die Beschwerde an die Datenschutzbehörde hinweisen.
* Weiterleitung und Verständigung im Gnadenverfahren (§ 187 Abs 2 Satz 3 bis 5), der Vorschlag der Bundesregierung.
* Wann die Vollstreckbarkeit verjährt: `Vollstreckungsverjaehrung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 186, 187, 194a bis 194e FinStrG (Tilgungsfrist, gemeinsame Tilgung, Gnade, Auskünfte und Löschung im Finanzstrafregister), OGH RS0076122, VwGH 97/15/0042, 99/13/0046 | `neue_strafe_verbindet`, `ohne_vollzug_keine_tilgung`, `tilgung_beispiele`, `registerauskunft_beispiele`

namespace AustrianLawLean.FinStrG.Tilgung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebungBao)
open Geltung (seit)

/-! ## Tilgungsfrist (§ 186) -/

/-- Eine Bestrafung durch eine Finanzstrafbehörde, das Bundesfinanzgericht oder den Verwaltungsgerichtshof. -/
structure Bestrafung where
  /-- Finanzordnungswidrigkeit; sonst ein anderes Finanzvergehen. -/
  ordnungswidrigkeit : Bool
  rechtskraft : Datum
  /-- Tag, seit dem alle Strafen vollzogen oder nachgesehen sind oder die Vollstreckbarkeit verjährt ist; `none`: noch nicht. -/
  erledigt : Option Datum
  deriving DecidableEq, Repr

/-- § 186 Abs 3 Satz 2: Dauer in Jahren. -/
def fristJahre (ordnungswidrigkeit : Bool) : Nat := if ordnungswidrigkeit then 3 else 5

/-- § 186 Abs 3: letzter Tag der Frist dieser Bestrafung für sich; `none`: Sie hat noch nicht begonnen. -/
def einzelEnde (b : Bestrafung) : Option Datum := b.erledigt.map fun d => Datum.plusJahre d (fristJahre b.ordnungswidrigkeit)

/-- Der spätere von zwei Tagen; `none`, solange eine der Fristen nicht begonnen hat. -/
def spaetestes : Option Datum → Option Datum → Option Datum
  | some a, some b => some (if Datum.le a b then b else a)
  | _, _ => none

/-- Läuft die Tilgungsfrist am Tag `tag` noch? Ohne begonnene Frist (`none`) immer. `offen`: nur, wenn sich das Ende an einem freien Tag verschiebt. -/
def laeuftNoch (ende : Option Datum) (tag : Datum) : Wertung :=
  match ende with
  | none => .ja
  | some e =>
    if Datum.le tag e then .ja
    else if e.jahr < 2000 then (if Datum.lt (Datum.plusMonate e 1) tag then .nein else .offen)
    else rechtzeitigMitOderOhneVerschiebungBao e tag

/-- § 186 Abs 4: Bestrafungen in der Reihenfolge ihrer Rechtskraft; jede kommt zur laufenden Gruppe, wenn deren Tilgung an diesem Tag noch nicht eingetreten ist. `none`: Das ist offen. -/
def gruppen (gruppe : List Bestrafung) (ende : Option Datum) : List Bestrafung → Option (List (List Bestrafung × Option Datum))
  | [] => some [(gruppe, ende)]
  | b :: bs => match laeuftNoch ende b.rechtskraft with
    | .ja => gruppen (gruppe ++ [b]) (spaetestes ende (einzelEnde b)) bs
    | .nein => (gruppen [b] (einzelEnde b) bs).map ((gruppe, ende) :: ·)
    | .offen => none

/-- Sind die Angaben stimmig? Die Liste ist nach der Rechtskraft geordnet, und keine Strafe ist vor ihrer Rechtskraft erledigt. -/
def stimmig (l : List Bestrafung) : Bool :=
  l.all (fun b => b.erledigt.all (Datum.le b.rechtskraft ·)) && (l.zip l.tail).all fun (a, b) => Datum.le a.rechtskraft b.rechtskraft

/-- § 186 Abs 3 und 4: letzter Tag vor der Tilgung für jede Bestrafung. `none` für das Ganze: Die Angaben sind nicht `stimmig`, oder eine neue Strafe wurde rechtskräftig, als offen war, ob die alte schon getilgt ist. -/
def tilgungsenden (l : List Bestrafung) : Option (List (Option Datum)) :=
  if !stimmig l then none
  else match l with
    | [] => some []
    | b :: bs => (gruppen [b] (einzelEnde b) bs).map (·.flatMap fun (g, e) => g.map fun _ => e)

/-- Beispiele: falsche Reihenfolge, erledigt vor der Rechtskraft, beides am selben Tag. -/
theorem tilgung_stimmig_beispiele :
    let a : Bestrafung := ⟨false, ⟨2021, 6, 1⟩, some ⟨2021, 12, 10⟩⟩
    let b : Bestrafung := ⟨true, ⟨2026, 12, 10⟩, some ⟨2026, 12, 17⟩⟩
    stimmig [a, b] = true ∧ tilgungsenden [b, a] = none ∧ tilgungsenden [{ a with erledigt := some ⟨2021, 5, 31⟩ }] = none ∧ tilgungsenden [{ a with erledigt := some ⟨2021, 6, 1⟩ }] = some [some ⟨2026, 6, 1⟩] ∧ stimmig [a, a] = true := by
  decide +kernel

/-- § 186 Abs 1: Ist die Bestrafung am Tag `heute` getilgt? Erst „mit Ablauf“ des letzten Tages. -/
def getilgt (ende : Option Datum) (heute : Datum) : Wertung := Wertung.nicht (laeuftNoch ende heute)

/-- Beispiel: Finanzvergehen, bezahlt am 10. Dezember 2021; die Frist läuft bis 10. Dezember 2026. Eine Ordnungswidrigkeit, rechtskräftig an diesem Tag und eine Woche später bezahlt, verschiebt beide bis 17. Dezember 2029, einen Tag später rechtskräftig nicht. -/
theorem tilgung_beispiele :
    let a : Bestrafung := ⟨false, ⟨2021, 6, 1⟩, some ⟨2021, 12, 10⟩⟩
    let b : Bestrafung := ⟨true, ⟨2026, 12, 10⟩, some ⟨2026, 12, 17⟩⟩
    let lang : Bestrafung := ⟨false, ⟨2022, 3, 1⟩, some ⟨2023, 1, 9⟩⟩
    tilgungsenden [a] = some [some ⟨2026, 12, 10⟩] ∧ getilgt (some ⟨2026, 12, 10⟩) ⟨2026, 12, 10⟩ = .nein ∧ getilgt (some ⟨2026, 12, 10⟩) ⟨2026, 12, 11⟩ = .ja ∧ getilgt none ⟨2026, 12, 11⟩ = .nein ∧
    tilgungsenden [a, b] = some [some ⟨2029, 12, 17⟩, some ⟨2029, 12, 17⟩] ∧ tilgungsenden [a, { b with rechtskraft := ⟨2026, 12, 11⟩ }] = some [some ⟨2026, 12, 10⟩, some ⟨2029, 12, 17⟩] ∧
    tilgungsenden [a, { b with rechtskraft := ⟨2022, 1, 5⟩, erledigt := some ⟨2022, 1, 20⟩ }] = some [some ⟨2026, 12, 10⟩, some ⟨2026, 12, 10⟩] ∧ tilgungsenden [a, { b with erledigt := none }] = some [none, none] ∧
    tilgungsenden [a, lang, { b with rechtskraft := ⟨2027, 6, 1⟩, erledigt := some ⟨2027, 6, 8⟩ }] = some [some ⟨2030, 6, 8⟩, some ⟨2030, 6, 8⟩, some ⟨2030, 6, 8⟩] ∧ tilgungsenden [] = some [] := by
  decide +kernel

/-- Beispiele: Das Ende fällt auf Samstag, 26. Dezember 2026; am Montag danach ist es offen. Vor dem Jahr 2000 ist der ganze Monat danach offen. -/
theorem tilgung_freier_tag_beispiele :
    let a : Bestrafung := ⟨false, ⟨2021, 6, 1⟩, some ⟨2021, 12, 26⟩⟩
    let b : Bestrafung := ⟨true, ⟨2026, 12, 28⟩, some ⟨2027, 1, 7⟩⟩
    getilgt (some ⟨2026, 12, 26⟩) ⟨2026, 12, 26⟩ = .nein ∧ getilgt (some ⟨2026, 12, 26⟩) ⟨2026, 12, 28⟩ = .offen ∧ getilgt (some ⟨2026, 12, 26⟩) ⟨2026, 12, 29⟩ = .ja ∧ tilgungsenden [a, b] = none ∧ tilgungsenden [a, { b with rechtskraft := ⟨2026, 12, 29⟩ }] = some [some ⟨2026, 12, 26⟩, some ⟨2030, 1, 7⟩] ∧
    getilgt (some ⟨1998, 6, 1⟩) ⟨1998, 6, 1⟩ = .nein ∧ getilgt (some ⟨1998, 6, 1⟩) ⟨1998, 7, 1⟩ = .offen ∧ getilgt (some ⟨1998, 6, 1⟩) ⟨1998, 7, 2⟩ = .ja ∧ getilgt (some ⟨1999, 6, 1⟩) ⟨1999, 6, 20⟩ = .offen ∧ getilgt (some ⟨2000, 6, 1⟩) ⟨2000, 6, 5⟩ = .ja := by
  decide +kernel

/-- **Befund (Abs 4):** Wird die zweite Strafe spätestens am letzten Tag der ersten Frist rechtskräftig, haben beide dasselbe Ende, und es liegt nicht vor dem der ersten allein. -/
theorem neue_strafe_verbindet (a b : Bestrafung) (ea eb : Datum) (ha : einzelEnde a = some ea) (hb : einzelEnde b = some eb) (hr : Datum.le b.rechtskraft ea = true) (hs : stimmig [a, b] = true) :
    tilgungsenden [a, b] = some [spaetestes (some ea) (some eb), spaetestes (some ea) (some eb)] ∧ (spaetestes (some ea) (some eb) = some ea ∨ Datum.le ea eb = true) := by
  constructor
  · simp [tilgungsenden, hs, gruppen, laeuftNoch, ha, hb, hr]
  · cases h : Datum.le ea eb <;> simp [spaetestes, h]

/-- **Satz:** Solange die Strafe weder vollzogen noch nachgesehen noch verjährt ist, wird sie nie getilgt. -/
theorem ohne_vollzug_keine_tilgung (b : Bestrafung) (h : b.erledigt = none) (heute : Datum) : (tilgungsenden [b]).map (·.map (getilgt · heute)) = some [.nein] := by
  simp [tilgungsenden, stimmig, gruppen, einzelEnde, getilgt, laeuftNoch, Wertung.nicht, h]

/-! ## Auskünfte aus dem Finanzstrafregister (§ 194d Abs 1 und 2) -/

/-- Wer Auskunft will. -/
inductive Stelle where
  | finanzstrafbehoerde
  | bundesfinanzgericht
  | finanzministerium
  | strafgericht
  | staatsanwaltschaft
  /-- `anspruch`: Es besteht eine gesetzliche Auskunftspflicht, oder die Stelle vollzieht Gesetze, die an eine solche Bestrafung Rechtsfolgen knüpfen. -/
  | andereInlaendische (anspruch : Bool)
  /-- `amtshilfe`: Der Stelle kann Amtshilfe gewährt werden. -/
  | auslaendische (amtshilfe : Bool)
  deriving DecidableEq, Repr

/-- Worüber Auskunft verlangt wird. -/
inductive Eintrag where
  /-- Noch keine rechtskräftige Bestrafung. -/
  | laufendesVerfahren
  | bestrafung
  | getilgteBestrafung
  deriving DecidableEq, Repr

/-- Antwort auf das Auskunftsersuchen. -/
inductive Auskunft where
  | zuErteilen
  /-- Sie darf erteilt werden. -/
  | erlaubt
  | verboten
  /-- § 194d ordnet sie nicht an und verbietet sie nicht ausdrücklich. -/
  | keineGrundlage
  deriving DecidableEq, Repr

/-- § 194d Abs 1 und 2 mit § 186 Abs 2. `finanzstrafrechtlich`: Die Auskunft dient finanzstrafrechtlichen Zwecken. `none`: vor dem 1. März 2014. -/
def auskunft (tag : Datum) (s : Stelle) (finanzstrafrechtlich : Bool) (e : Eintrag) : Option Auskunft :=
  if !seit .bfgVerhandlung2014 tag then none
  else some (match s with
    | .finanzstrafbehoerde | .bundesfinanzgericht | .finanzministerium => if finanzstrafrechtlich then .zuErteilen else if e = .getilgteBestrafung then .verboten else .keineGrundlage
    | .strafgericht | .staatsanwaltschaft => if e = .getilgteBestrafung then .verboten else if finanzstrafrechtlich then .zuErteilen else .keineGrundlage
    | .andereInlaendische anspruch => match e with
      | .getilgteBestrafung => .verboten
      | .bestrafung => if anspruch then .zuErteilen else .keineGrundlage
      | .laufendesVerfahren => .keineGrundlage
    | .auslaendische amtshilfe => if e = .getilgteBestrafung || !amtshilfe then .verboten else .erlaubt)

/-- Beispiele zu jeder Stelle und dem Grenztag. -/
theorem registerauskunft_beispiele :
    let a := auskunft ⟨2026, 12, 24⟩
    a .finanzstrafbehoerde true .getilgteBestrafung = some .zuErteilen ∧ a .bundesfinanzgericht true .getilgteBestrafung = some .zuErteilen ∧ a .finanzministerium true .laufendesVerfahren = some .zuErteilen ∧ a .finanzstrafbehoerde false .bestrafung = some .keineGrundlage ∧ a .finanzministerium false .getilgteBestrafung = some .verboten ∧
    a .strafgericht true .getilgteBestrafung = some .verboten ∧ a .staatsanwaltschaft true .getilgteBestrafung = some .verboten ∧ a .strafgericht true .bestrafung = some .zuErteilen ∧ a .staatsanwaltschaft true .laufendesVerfahren = some .zuErteilen ∧ a .strafgericht false .bestrafung = some .keineGrundlage ∧
    a (.andereInlaendische true) false .bestrafung = some .zuErteilen ∧ a (.andereInlaendische false) false .bestrafung = some .keineGrundlage ∧ a (.andereInlaendische true) false .laufendesVerfahren = some .keineGrundlage ∧ a (.andereInlaendische true) false .getilgteBestrafung = some .verboten ∧
    a (.auslaendische true) true .bestrafung = some .erlaubt ∧ a (.auslaendische true) true .getilgteBestrafung = some .verboten ∧ a (.auslaendische false) true .bestrafung = some .verboten ∧
    auskunft ⟨2014, 3, 1⟩ .bundesfinanzgericht true .bestrafung = some .zuErteilen ∧ auskunft ⟨2014, 2, 28⟩ .bundesfinanzgericht true .bestrafung = none := by
  decide

/-! ## Löschung (§ 194c Abs 2) -/

/-- Bis wann die Daten zu löschen sind. -/
inductive Loeschung where
  | unverzueglich
  | spaetestens (tag : Datum)
  /-- Keiner der Fälle des Abs 2 ist eingetreten. -/
  | nochNicht
  deriving DecidableEq, Repr

/-- § 194c Abs 2: Es zählt das früheste Ereignis. `einstellung`: rechtskräftige Einstellung; `tilgung`: letzter Tag der Tilgungsfrist (die Tilgung tritt mit seinem Ablauf ein); `tod`: Tag, an dem die Behörde vom Tod erfuhr. -/
def loeschung (unzulaessigAufgenommen : Bool) (einstellung tilgung tod : Option Datum) : Loeschung :=
  if unzulaessigAufgenommen then .unverzueglich
  else match [einstellung, tilgung, tod].filterMap id with
    | [] => .nochNicht
    | d :: ds => .spaetestens (Datum.plusJahre (ds.foldl (fun a b => if Datum.le a b then a else b) d) 2)

/-- Beispiele zu jedem Ereignis. -/
theorem registerloeschung_beispiele :
    loeschung false none none none = .nochNicht ∧ loeschung true none none none = .unverzueglich ∧ loeschung false (some ⟨2026, 3, 1⟩) none none = .spaetestens ⟨2028, 3, 1⟩ ∧ loeschung false none (some ⟨2026, 12, 10⟩) none = .spaetestens ⟨2028, 12, 10⟩ ∧
    loeschung false none (some ⟨2026, 12, 10⟩) (some ⟨2025, 5, 5⟩) = .spaetestens ⟨2027, 5, 5⟩ ∧ loeschung false none (some ⟨2024, 1, 2⟩) (some ⟨2025, 5, 5⟩) = .spaetestens ⟨2026, 1, 2⟩ := by
  decide +kernel

/-! ## Gnade (§ 187) -/

/-- Wer die Strafe verhängt hat. -/
inductive Strafstelle where
  | finanzstrafbehoerde
  /-- Die Finanzstrafbehörde; das Bundesfinanzgericht hat die Beschwerde dagegen abgewiesen. -/
  | behoerdeVomGerichtBestaetigt
  | bundesfinanzgericht
  | verwaltungsgerichtshof
  deriving DecidableEq, Repr

/-- Wer Gnade üben kann. -/
inductive Gnadentraeger where
  | finanzministerium
  | bundespraesident
  | offen
  deriving DecidableEq, Repr

/-- § 187 Abs 1 und 2 (seit 1. Jänner 2014, davor `none`). Einzubringen ist das Ansuchen immer beim Bundesministerium für Finanzen. -/
def gnadentraeger (tag : Datum) (s : Strafstelle) : Option Gnadentraeger :=
  if !seit .bundesfinanzgericht2014 tag then none
  else some (match s with
    | .finanzstrafbehoerde => .finanzministerium
    | .behoerdeVomGerichtBestaetigt => .offen
    | .bundesfinanzgericht | .verwaltungsgerichtshof => .bundespraesident)

/-- Was erbeten wird. -/
inductive Gnadenmittel where
  /-- Nachsicht der ganzen Strafe oder eines Teils. -/
  | nachsicht
  /-- Umwandlung einer Freiheitsstrafe in eine Geldstrafe. -/
  | umwandlung
  /-- Freigabe verfallener Gegenstände an den früheren Eigentümer. -/
  | freigabe
  deriving DecidableEq, Repr

/-- § 187: Steht das Mittel dem Träger zu? -/
def mittelMoeglich : Gnadentraeger → Gnadenmittel → Wertung
  | .finanzministerium, _ => .ja
  | .bundespraesident, .nachsicht => .ja
  | .offen, .nachsicht => .ja
  | _, _ => .offen

/-- Antwort des Ministeriums auf ein Gnadenansuchen (Abs 1). -/
inductive Gnadenantwort where
  /-- Ohne Ansuchen keine Gnade. -/
  | keinAnsuchen
  /-- Keine berücksichtigungswürdigen Umstände: abzuweisen. -/
  | abzuweisen
  /-- Die Umstände liegen vor; es entscheidet das Ermessen, ein Recht auf Nachsicht besteht nicht (Abs 3). -/
  | ermessen
  | offen
  deriving DecidableEq, Repr

/-- § 187 Abs 1 und 3 mit VwGH 97/15/0042. `nurGeldnot`: Der Bestrafte bringt nur vor, dass er nicht zahlen kann (VwGH 99/13/0046: für sich allein kein Grund). -/
def gnadenantwort (ansuchen nurGeldnot : Bool) (umstaende : Wertung) : Gnadenantwort :=
  if !ansuchen then .keinAnsuchen
  else if nurGeldnot then .abzuweisen
  else match umstaende with
    | .ja => .ermessen
    | .nein => .abzuweisen
    | .offen => .offen

/-- Beispiele zur Gnade und dem Grenztag. -/
theorem gnade_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    gnadentraeger t .finanzstrafbehoerde = some .finanzministerium ∧ gnadentraeger t .behoerdeVomGerichtBestaetigt = some .offen ∧ gnadentraeger t .bundesfinanzgericht = some .bundespraesident ∧ gnadentraeger t .verwaltungsgerichtshof = some .bundespraesident ∧ gnadentraeger ⟨2014, 1, 1⟩ .finanzstrafbehoerde = some .finanzministerium ∧ gnadentraeger ⟨2013, 12, 31⟩ .finanzstrafbehoerde = none ∧
    mittelMoeglich .finanzministerium .umwandlung = .ja ∧ mittelMoeglich .finanzministerium .freigabe = .ja ∧ mittelMoeglich .bundespraesident .nachsicht = .ja ∧ mittelMoeglich .bundespraesident .umwandlung = .offen ∧ mittelMoeglich .bundespraesident .freigabe = .offen ∧ mittelMoeglich .offen .nachsicht = .ja ∧ mittelMoeglich .offen .umwandlung = .offen ∧
    gnadenantwort true false .ja = .ermessen ∧ gnadenantwort true false .nein = .abzuweisen ∧ gnadenantwort true false .offen = .offen ∧ gnadenantwort true true .ja = .abzuweisen ∧ gnadenantwort false false .ja = .keinAnsuchen := by
  decide

end AustrianLawLean.FinStrG.Tilgung
