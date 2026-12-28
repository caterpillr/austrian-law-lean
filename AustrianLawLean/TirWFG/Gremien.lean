import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumOrdnung
import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Beirat, Kuratorium, Fachausschuß (§§ 37, 38, 40, 41, 42 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 28. Dezember 2026:
§ 37 (`LTI40049849`), § 38 (`LTI40049850`), § 41 (`LTI40049851`), § 42 (`LTI40049852`), alle in Kraft seit 1. Jänner 2024,
§ 40 (`LTI40006213`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 37 Abs 2 (Auszug):** „wobei bei der Ermittlung dieses Stärkeverhältnisses von der Gesamtzahl elf auszugehen und der Vorsitzende auf die
  Anzahl der Mitglieder, für die seiner Partei das Vorschlagsrecht zusteht, anzurechnen ist.“
* **§ 38 Abs 1:** „Der Vorsitzende hat den Wohnbauförderungsbeirat nach Bedarf, mindestens jedoch einmal jährlich und überdies binnen zwei
  Wochen dann einzuberufen, wenn die Landesregierung oder mindestens drei Mitglieder des Wohnbauförderungsbeirates dies verlangen.“
* **§ 38 Abs 4:** „Der Wohnbauförderungsbeirat faßt seine Beschlüsse mit einfacher Mehrheit der Stimmen der anwesenden Mitglieder.
  Stimmenthaltung gilt als Ablehnung. Bei Stimmengleichheit gibt die Stimme des Vorsitzenden den Ausschlag.“
* **§ 41 Abs 2:** „Das Kuratorium ist beschlußfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und der Vorsitzende oder sein
  Stellvertreter und mindestens zwei weitere Mitglieder anwesend sind.“
* **§ 42 Abs 5:** „Der Fachausschuß ist beschlußfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und der Vorsitzende und mindestens
  fünf weitere Mitglieder anwesend sind.“

## Geltungsbeginn

Die Funktionen mit Tag (der Sitzung, der Einberufung, der Neuwahl; nicht `angenommen`, `umlaufAngenommen` und
`mindestSitzungenJaehrlich`, die nur die geltende Fassung wiedergeben) antworten vor dem 1. Jänner 2024 mit `none`; § 40 verweist auf
§ 37 und wird mit diesem Datum gerechnet.

Vor 2024 (Fassung vom 31. Dezember 2023) kannten §§ 38 und 42 weder Videokonferenz noch Umlaufweg, § 41 Abs 2 erlaubte dem Kuratorium den
Umlauf in dringenden Fällen ohne nähere Regel. Geändert mit LGBl. Nr. 85/2023, Art. 57, ohne Übergangsbestimmung (Art. 68 Abs 1).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS): VwGH ‚Wohnbauförderungsgesetz Tirol Eigenmittelersatzdarlehen‘ und ‚Eigenmittelersatzdarlehen Tirol‘ (drei
Treffer, keiner zum TWFG 1991), Justiz ‚Eigenmittelersatzdarlehen‘ (21 Treffer, die zehn neuesten gelesen) und ‚Wohnbauförderung Tirol
Veräußerungsverbot‘ (sechs Treffer, alle gelesen), VwGH und LVwG ‚Wohnbauförderungsbeirat‘ (kein Treffer). Die Volltexte sind nach den
Suchworten durchgesehen; keiner wendet eine der hier modellierten Bestimmungen an.
Norm-Abfragen ‚TWFG 1991 §6‘, ‚§12‘, ‚§45‘ und ‚WohnbauförderungsG Tir 1991‘ (VwGH, Justiz): kein Treffer. Volltext VwGH ‚Tiroler
Wohnbauförderungsgesetz 1991‘: neun Treffer, keiner legt eine der hier modellierten Bestimmungen aus. Nach VwGH 9. Juni 1994, 94/06/0100
(Beschluss), werden Förderungen nach diesem Gesetz nicht in der Hoheitsverwaltung gewährt; zu den Gremien sagt der Beschluss nichts.

## Lesarten

* **d'Hondt:** Die Verteilung nimmt die Mandate der Parteien im Landtag als Stärke. Sind für den letzten Sitz zwei Parteien gleichauf, sagt der
  Text nicht, wer ihn bekommt: `none`. Bekommt die Partei des Vorsitzenden nach der Rechnung keinen Sitz, ist die Anrechnung ebenfalls nicht
  geregelt (`none`).
* **„innerhalb eines Monats“ und „binnen zwei Wochen“:** § 902 Abs 2 ABGB analog; ein Ende auf Samstag, Sonntag oder Feiertag kann sich nach
  der Zivilrechtsregel verschieben, der Text sagt dazu nichts: dazwischen `offen`.
* **§ 38 Abs 4:** Der Vorsitzende stimmt mit den Anwesenden ab; die Zahlen enthalten seine Stimme, sein Votum entscheidet bei Gleichstand.
* **§ 42 Abs 5** nennt keinen Stellvertreter: Ohne den Vorsitzenden ist der Fachausschuß nach dem Wortlaut nicht beschlußfähig
  (`fachausschuss_ohne_vorsitz`).

## Befunde

* **Für den Fachausschuß nennt § 42 Abs 5 keinen Stellvertreter des Vorsitzenden** (`fachausschuss_ohne_vorsitz`), anders als beim
  Beirat und beim Kuratorium. Daneben besteht der Umlaufweg (§ 42 Abs 7).

## Nicht modelliert

* § 36 und § 39 (Aufgaben ohne Schwelle).
* @nicht-modelliert 20000205/p37/abs3/satz1: Bestellung je eines Ersatzmitglieds; Organisationsakt.
* @nicht-modelliert 20000205/p37/abs4: Bestellung und Reihenfolge der zwei Stellvertreter; in die Beschlußfähigkeit geht nur ein, ob ein Stellvertreter da ist.
* @nicht-modelliert 20000205/p37/abs5: Gelöbnis; das Gesetz knüpft keine Rechtsfolge daran.
* @nicht-modelliert 20000205/p37/abs7: Amtsdauer nach der des Landtags und Weiterführung bis zur Neubestellung; keine eigene Zahl oder Frist.
* @nicht-modelliert 20000205/p37/abs9: Nachbestellung für die restliche Amtsdauer; Organisationsakt ohne Frist.
* @nicht-modelliert 20000205/p37/abs10: Ehrenamt; Reisekostenvergütung und Reisezulage richten sich nach den Vorschriften für Landesbeamte, die hier nicht modelliert sind (die volle Tagesgebühr wirkt nur in dieser Rechnung).
* @nicht-modelliert 20000205/p38/abs2/satz1: Zulassung der Videokonferenz; die Wirkung auf die Anwesenheit steht in lit a.
* @nicht-modelliert 20000205/p38/abs2/satz2: Einleitung zu lit a bis d.
* @nicht-modelliert 20000205/p38/abs2/litb: Ordnungsvorschrift über die Unterlagen ohne genannte Rechtsfolge.
* @nicht-modelliert 20000205/p38/abs2/litc: Inhalt der Niederschrift.
* @nicht-modelliert 20000205/p38/abs2/litd: Zuschaltung beigezogener Personen ohne Stimmrecht.
* @nicht-modelliert 20000205/p38/abs6: Nichtöffentlichkeit; Recht und auf Verlangen des Vorsitzenden Pflicht des Abteilungsleiters zur Teilnahme mit beratender Stimme sowie Sachverständige; zählt weder für Beschlußfähigkeit noch für Mehrheit.
* @nicht-modelliert 20000205/p38/abs7: Auftrag zu einer Geschäftsordnung; das Gesetz nennt nur die zu regelnden Gegenstände.
* @nicht-modelliert 20000205/p38/abs8: Kanzleiarbeiten.
* @nicht-modelliert 20000205/p40/abs3: Bestellung eines Stellvertreters; ob er da ist, ist Eingabe der Beschlußfähigkeit.
* @nicht-modelliert 20000205/p42/abs1: Einrichtung und Aufgabe des Fachausschusses.
* @nicht-modelliert 20000205/p42/abs8: Mitteilung ermittelter Änderungen; keine Frist außer „unverzüglich“ und keine Rechtsfolge.
* @nicht-modelliert 20000205/p42/abs9: Geschäftsführung und Kanzleiarbeiten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 38, 40, 41, 42 TWFG 1991 | `vorschlagsrechte`, `beschlussfaehig`, `fachausschuss_ohne_vorsitz`

namespace AustrianLawLean.TirWFG.Gremien

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Beginn der geltenden Fassungen der §§ 37, 38, 41 und 42. -/
def fassung2024 : Datum := ⟨2024, 1, 1⟩

/-- Die drei Gremien. -/
inductive Gremium where
  | beirat
  | kuratorium
  | fachausschuss
  deriving DecidableEq, Repr

/-- Gesamtzahl für die d'Hondt-Rechnung samt Vorsitzendem (§§ 37 Abs 2, 40 Abs 2: elf bzw. fünf, also zehn bzw. vier weitere Mitglieder); beim Fachausschuß gibt es kein
    Vorschlagsrecht der Parteien.
    @key 20000205/p37/abs1
    @key 20000205/p40/abs1 -/
def gesamtzahl : Gremium → Option Nat
  | .beirat => some 11
  | .kuratorium => some 5
  | .fachausschuss => none

/-- Zahl der weiteren Mitglieder neben dem Vorsitzenden (§ 37 Abs 1: zehn; § 40 Abs 1: vier; § 42 Abs 2: der Abteilungsleiter, je ein Vertreter
    von sechs Stellen und zwei des Revisionsverbandes, zusammen neun).
    @key 20000205/p42/abs2 -/
def weitereMitglieder : Gremium → Nat
  | .beirat => 10
  | .kuratorium => 4
  | .fachausschuss => 9

/-- § 37 Abs 3 Satz 2 (nach § 40 Abs 4 auch für das Kuratorium): Darf dieses Ersatzmitglied das verhinderte Mitglied vertreten? Das eigene oder
    ein anderes von derselben Partei vorgeschlagenes. Vorausgesetzt ist, dass das Mitglied verhindert ist und die vertretende Person Ersatzmitglied ist.
    @key 20000205/p37/abs3/satz2 -/
def vertretungZulaessig (stichtag : Datum) (eigenesErsatzmitglied vonDerselbenParteiVorgeschlagen : Bool) : Option Bool :=
  if Datum.lt stichtag fassung2024 then none else some (eigenesErsatzmitglied || vonDerselbenParteiVorgeschlagen)

/-- Ist der letzte Sitz zwischen zwei Parteien gleichauf? Dann ist der Quotient des letzten Sitzes einer Partei gleich dem nächsten einer
    anderen. -/
def gleichauf (n : Nat) (mandate sitze : Nat → Nat) : Bool :=
  (List.range n).any fun i => (List.range n).any fun j =>
    i != j && decide (0 < sitze i) && decide (mandate i * (sitze j + 1) = mandate j * sitze i)

/-- § 37 Abs 2 und § 40 Abs 2: die Zahl der weiteren Mitglieder, für die jeder Partei das Vorschlagsrecht zusteht. `mandate` sind die
    Mandate im Landtag der Parteien 0 bis n-1; `vorsitz` ist die Partei des Vorsitzenden, dessen Sitz angerechnet wird.
    Dass nur Mitglieder des Beirats in das Kuratorium bestellt werden dürfen (§ 40 Abs 2), prüft das nicht.
    @key 20000205/p37/abs2
    @key 20000205/p40/abs2 -/
def vorschlagsrechte (stichtag : Datum) (g : Gremium) (mandate : List Nat) (vorsitz : Nat) : Option (List Nat) :=
  match gesamtzahl g with
  | none => none
  | some k =>
    let n := mandate.length
    let m := fun i => mandate.getD i 0
    let s := AustrianLawLean.NRWO.Mandatsverteilung.dhondt n k m
    if Datum.lt stichtag fassung2024 || !decide (vorsitz < n) || gleichauf n m s || s vorsitz = 0 then none
    else some ((List.range n).map fun i => if i = vorsitz then s i - 1 else s i)

/-- § 37 Abs 2: Frist eines Monats ab der Neuwahl der Landesregierung für den Vorschlag. -/
def vorschlagEnde (k : Fristkalender) (neuwahl : Datum) : Option Ende :=
  if Datum.lt neuwahl fassung2024 then none
  else
    let tag := Datum.toTag (Datum.plusMonate neuwahl 1)
    some (Ende.aus tag (Regel.zivilrecht.ende k tag).spaet)

/-- § 37 Abs 2: Ist der Vorschlag rechtzeitig? Sonst erfolgt die Bestellung ohne Vorschlag.
    @key 20000205/p37/abs2 -/
def vorschlagRechtzeitig (k : Fristkalender) (neuwahl erstattet : Datum) : Option Wertung :=
  (vorschlagEnde k neuwahl).map fun e => e.rechtzeitig (Datum.toTag erstattet)

/-- § 37 Abs 6 und 8: Muss die Landesregierung die Bestellung widerrufen? Wer die Wählbarkeit zum Landtag verliert.
    Für das Kuratorium nach § 40 Abs 4 (davon hier nur der Widerruf aus § 37 Abs 8).
    @key 20000205/p37/abs8
    @key 20000205/p40/abs4 -/
def widerrufPflicht (stichtag : Datum) (waehlbarZumLandtag : Bool) : Option Bool :=
  if Datum.lt stichtag fassung2024 then none else some (!waehlbarZumLandtag)

/-- § 37 Abs 6 (nach § 40 Abs 4 auch für das Kuratorium): Darf die Person als weiteres Mitglied oder Ersatzmitglied bestellt werden? `false`
    heißt: nein; `true` heißt nur, dass Abs 6 nicht entgegensteht.
    @key 20000205/p37/abs6
    @key 20000205/p40/abs4 -/
def bestellungNichtAusgeschlossen (stichtag : Datum) (waehlbarZumLandtag : Bool) : Option Bool :=
  if Datum.lt stichtag fassung2024 then none else some waehlbarZumLandtag

/-- § 37 Abs 8: Wirksamkeit eines schriftlichen Verzichts: mit dem Einlangen, außer die Erklärung nennt einen späteren Zeitpunkt. Ein früher
    genannter Zeitpunkt ist nicht geregelt (`none`), ein mündlicher Verzicht wirkt nicht.
    @key 20000205/p37/abs8 -/
def verzichtWirksamAm (schriftlich : Bool) (eingelangt : Datum) (genannt : Option Datum) : Option Datum :=
  if !schriftlich || Datum.lt eingelangt fassung2024 then none
  else
    match genannt with
    | none => some eingelangt
    | some t => if Datum.lt t eingelangt then none else some t

/-- Mindestzahl der Sitzungen im Jahr (§ 38 Abs 1, § 41 Abs 1, § 42 Abs 3).
    @key 20000205/p42/abs3 -/
def mindestSitzungenJaehrlich : Gremium → Nat
  | .beirat => 1
  | .kuratorium => 4
  | .fachausschuss => 1

/-- § 38 Abs 1, § 41 Abs 1: Muss der Vorsitzende auf Verlangen binnen zwei Wochen einberufen? Die Landesregierung genügt allein, sonst drei
    Mitglieder des Beirats oder zwei des Kuratoriums; § 42 kennt kein Verlangen (`none`).
    @key 20000205/p38/abs1
    @key 20000205/p41/abs1 -/
def einberufungAufVerlangen (stichtag : Datum) (g : Gremium) (landesregierung : Bool) (mitglieder : Nat) : Option Bool :=
  if Datum.lt stichtag fassung2024 then none
  else
    match g with
    | .beirat => some (landesregierung || decide (3 ≤ mitglieder))
    | .kuratorium => some (landesregierung || decide (2 ≤ mitglieder))
    | .fachausschuss => none

/-- Ende der zwei Wochen ab dem Verlangen. -/
def einberufungEnde (k : Fristkalender) (verlangtAm : Datum) : Option Ende :=
  if Datum.lt verlangtAm fassung2024 then none
  else
    let tag := Datum.toTag (Datum.plusTage verlangtAm 14)
    some (Ende.aus tag (Regel.zivilrecht.ende k tag).spaet)

/-- Wer bei der Sitzung da ist. -/
structure Sitzung where
  alleEingeladen : Bool
  vorsitzender : Bool
  stellvertreter : Bool
  /-- Weitere anwesende Mitglieder (ohne Vorsitzenden und den vertretenden Stellvertreter). -/
  weitere : Nat

/-- § 38 Abs 3, § 41 Abs 2, § 42 Abs 5: Beschlußfähigkeit. Per Video Zugeschaltete gelten als anwesend (§ 38 Abs 2 lit a, nach § 41 Abs 3 auch
    im Kuratorium, nach § 42 Abs 4 im Fachausschuß): Sie werden wie persönlich Anwesende in `vorsitzender`, `stellvertreter` oder `weitere`
    eingetragen. Die mündliche Stimmabgabe nach Aufruf (lit a zweiter Teil) ist nicht modelliert. Mehr weitere Anwesende, als das Gremium
    Mitglieder hat (beim Beirat und Kuratorium um eines weniger, wenn ein Stellvertreter aus ihrem Kreis den Vorsitzenden vertritt):
    `none`. Ob ein Ersatzmitglied wirksam vertritt, prüft `vertretungZulaessig`; `weitere` zählt nur wirksam Vertretende.
    @key 20000205/p38/abs2/lita
    @key 20000205/p42/abs4
    @key 20000205/p38/abs3
    @key 20000205/p41/abs2
    @key 20000205/p42/abs5 -/
def beschlussfaehig (stichtag : Datum) (g : Gremium) (s : Sitzung) : Option Bool :=
  if Datum.lt stichtag fassung2024 ||
      decide (weitereMitglieder g - (if g != .fachausschuss && !s.vorsitzender && s.stellvertreter then 1 else 0) < s.weitere) then none
  else some <|
    s.alleEingeladen &&
      match g with
      | .beirat => (s.vorsitzender || s.stellvertreter) && decide (5 ≤ s.weitere)
      | .kuratorium => (s.vorsitzender || s.stellvertreter) && decide (2 ≤ s.weitere)
      | .fachausschuss => s.vorsitzender && decide (5 ≤ s.weitere)

/-- § 38 Abs 4 (nach § 41 Abs 3 und § 42 Abs 6 auch für Kuratorium und Fachausschuß): Ist der Antrag angenommen? Enthaltung zählt als
    Ablehnung; bei Gleichstand entscheidet die Stimme des Vorsitzenden.
    @key 20000205/p38/abs4
    @key 20000205/p41/abs3
    @key 20000205/p42/abs6 -/
def angenommen (ja nein enthaltung : Nat) (vorsitzendeStimmeJa : Bool) : Bool :=
  decide (nein + enthaltung < ja) || (decide (ja = nein + enthaltung) && decide (0 < ja) && vorsitzendeStimmeJa)

/-- § 38 Abs 5 (Umlaufweg, nach § 41 Abs 3 und § 42 Abs 7 sinngemäß): Keine Stimmabgabe binnen offener Frist gilt als Ablehnung. `uebrige`
    ist die Zahl der Mitglieder außer dem Vorsitzenden, denen der Antrag zugeht (höchstens `weitereMitglieder g`).
    `zugeleitet`: Der Antrag ging allen Mitgliedern mit Frist zur Stimmabgabe zu; sonst `none`. Ob die Stimme des Vorsitzenden mitzählt, sagt Abs 5 nicht:
    Das Modell antwortet nur, wenn beide Lesarten gleich ausgehen. `none` auch, wenn kein dringender Fall vorliegt (dann nennt Abs 5 keinen
    Umlaufweg) oder mehr Stimmen als Adressaten angegeben sind.
    @key 20000205/p38/abs5
    @key 20000205/p42/abs7 -/
def umlaufAngenommen (g : Gremium) (dringend zugeleitet : Bool) (uebrige ja nein enthaltung : Nat) (vorsitzendeStimmeJa : Bool) : Option Bool :=
  if !dringend || !zugeleitet || weitereMitglieder g < uebrige || uebrige < ja + nein + enthaltung then none
  else
    let ablehnend := nein + enthaltung + (uebrige - (ja + nein + enthaltung))
    let ohne := angenommen ja ablehnend 0 vorsitzendeStimmeJa
    let mit_ := if vorsitzendeStimmeJa then angenommen (ja + 1) ablehnend 0 true else angenommen ja (ablehnend + 1) 0 false
    if ohne = mit_ then some ohne else none

/-! ## Beispiele und Sätze -/

def sitzung2026 : Datum := ⟨2026, 6, 15⟩

/-- Beispiel: 15, 7 und 3 Mandate, Vorsitz bei der stärksten Partei: Von 11 Sitzen fallen 7, 3 und 1 an; nach Anrechnung 6, 3, 1. Bei 10, 10, 5 ist der elfte Sitz gleichauf. -/
theorem vorschlag_beispiel :
    vorschlagsrechte sitzung2026 .beirat [15, 7, 3] 0 = some [6, 3, 1] ∧
    vorschlagsrechte sitzung2026 .kuratorium [15, 7, 3] 0 = some [3, 1, 0] ∧
    vorschlagsrechte sitzung2026 .beirat [10, 10, 5] 0 = none ∧
    vorschlagsrechte sitzung2026 .kuratorium [10, 10] 0 = none ∧
    vorschlagsrechte sitzung2026 .kuratorium [30, 1] 1 = none ∧
    vorschlagsrechte sitzung2026 .fachausschuss [15, 7, 3] 0 = none ∧
    vorschlagsrechte ⟨2023, 12, 31⟩ .beirat [15, 7, 3] 0 = none := by decide +kernel

/-- Ein Monat: am letzten Tag rechtzeitig, am Tag danach nicht; fällt das Ende auf einen Samstag, bleibt der Montag offen. -/
theorem vorschlag_frist :
    vorschlagRechtzeitig kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 4, 9⟩ = some .ja ∧
    vorschlagRechtzeitig kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 4, 10⟩ = some .nein ∧
    vorschlagRechtzeitig kalender2026 ⟨2026, 3, 11⟩ ⟨2026, 4, 11⟩ = some .ja ∧
    vorschlagRechtzeitig kalender2026 ⟨2026, 3, 11⟩ ⟨2026, 4, 13⟩ = some .offen ∧
    vorschlagRechtzeitig kalender2026 ⟨2026, 3, 11⟩ ⟨2026, 4, 14⟩ = some .nein := by decide +kernel

theorem einberufung_grenzen :
    einberufungAufVerlangen sitzung2026 .beirat false 2 = some false ∧ einberufungAufVerlangen sitzung2026 .beirat false 3 = some true ∧
    einberufungAufVerlangen sitzung2026 .kuratorium false 1 = some false ∧
    einberufungAufVerlangen sitzung2026 .kuratorium false 2 = some true ∧
    einberufungAufVerlangen sitzung2026 .beirat true 0 = some true ∧
    einberufungAufVerlangen sitzung2026 .fachausschuss true 0 = none ∧
    (einberufungEnde kalender2026 ⟨2026, 6, 1⟩).map Ende.frueh = some (Datum.toTag ⟨2026, 6, 15⟩) ∧
    mindestSitzungenJaehrlich .kuratorium = 4 := by decide +kernel

theorem beschlussfaehig_grenzen :
    beschlussfaehig sitzung2026 .beirat ⟨true, false, true, 5⟩ = some true ∧
    beschlussfaehig sitzung2026 .beirat ⟨true, true, false, 4⟩ = some false ∧
    beschlussfaehig sitzung2026 .beirat ⟨false, true, false, 10⟩ = some false ∧
    beschlussfaehig sitzung2026 .kuratorium ⟨true, true, false, 2⟩ = some true ∧
    beschlussfaehig sitzung2026 .kuratorium ⟨true, true, false, 1⟩ = some false ∧
    beschlussfaehig sitzung2026 .fachausschuss ⟨true, true, false, 5⟩ = some true := by decide

/-- Ohne den Vorsitzenden ist der Fachausschuß nicht beschlußfähig, auch wenn alle neun weiteren Mitglieder da sind. -/
theorem fachausschuss_ohne_vorsitz (alle stv : Bool) (n : Nat) (h : n ≤ 9) :
    beschlussfaehig sitzung2026 .fachausschuss ⟨alle, false, stv, n⟩ = some false := by
  simp [beschlussfaehig, weitereMitglieder, sitzung2026, fassung2024, Datum.lt, Nat.not_lt.mpr h]

example : beschlussfaehig sitzung2026 .fachausschuss ⟨true, false, true, 9⟩ = some false :=
  fachausschuss_ohne_vorsitz _ _ _ (by decide)

theorem besetzung_und_vertretung :
    beschlussfaehig sitzung2026 .beirat ⟨true, true, false, 10⟩ = some true ∧
    beschlussfaehig sitzung2026 .beirat ⟨true, true, false, 11⟩ = none ∧
    beschlussfaehig sitzung2026 .kuratorium ⟨true, true, false, 5⟩ = none ∧
    beschlussfaehig sitzung2026 .fachausschuss ⟨true, true, false, 10⟩ = none ∧
    vertretungZulaessig sitzung2026 true false = some true ∧ vertretungZulaessig sitzung2026 false true = some true ∧
    vertretungZulaessig sitzung2026 false false = some false ∧ vertretungZulaessig ⟨2023, 12, 31⟩ true true = none ∧
    bestellungNichtAusgeschlossen ⟨2023, 12, 31⟩ true = none := by decide

theorem mehrheit_grenzen :
    angenommen 4 3 0 false = true ∧ angenommen 3 2 1 false = false ∧ angenommen 3 2 1 true = true ∧
    angenommen 3 4 0 true = false ∧ angenommen 0 0 0 true = false ∧
    umlaufAngenommen .beirat true true 10 7 0 0 false = some true ∧ umlaufAngenommen .beirat true true 10 4 0 0 true = some false ∧
    umlaufAngenommen .beirat true true 9 5 0 0 false = none ∧ umlaufAngenommen .beirat true true 10 5 0 0 true = some true ∧
    umlaufAngenommen .beirat false true 10 10 0 0 true = none ∧ umlaufAngenommen .beirat true true 10 8 3 0 true = none := by decide

theorem verzicht_beispiele :
    verzichtWirksamAm true ⟨2026, 2, 3⟩ none = some ⟨2026, 2, 3⟩ ∧
    verzichtWirksamAm true ⟨2026, 2, 3⟩ (some ⟨2026, 3, 1⟩) = some ⟨2026, 3, 1⟩ ∧
    verzichtWirksamAm true ⟨2026, 2, 3⟩ (some ⟨2026, 2, 2⟩) = none ∧
    verzichtWirksamAm false ⟨2026, 2, 3⟩ none = none ∧
    widerrufPflicht sitzung2026 false = some true ∧ widerrufPflicht sitzung2026 true = some false ∧
    bestellungNichtAusgeschlossen sitzung2026 false = some false ∧ bestellungNichtAusgeschlossen sitzung2026 true = some true := by decide

end AustrianLawLean.TirWFG.Gremien
