import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Steiermärkische Gemeindeordnung 1967: Prüfungsausschuss, Verwaltungsstrafen und Auflösung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, abgerufen am
27. Dezember 2026: § 86a (`LST40027565`, seit 18. Dezember 2020), § 101c (`LST40034821`, seit 1. September 2025),
§ 103 (`LST40024960`, seit 3. Dezember 2019). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 86a Abs 1:** „Jeder im Gemeinderat vertretenen Wahlpartei steht mindestens ein Mitglied zu.“
* **§ 86a Abs 3:** „Für die Wahl des Obmannes steht jener Wahlpartei das Vorschlagsrecht zu, die im Gemeindevorstand nicht
  vertreten ist. Steht unter dieser Voraussetzung mehreren Wahlparteien das Vorschlagsrecht zu, so steht das Vorschlagsrecht
  der stimmenschwächsten dieser Wahlparteien zu. Bei Stimmengleichheit entscheidet das Los. Gehören dem Gemeindevorstand alle
  im Gemeinderat vertretenen Wahlparteien an, so steht der stimmenschwächsten Wahlpartei das Vorschlagsrecht für den Obmann
  des Prüfungsausschusses zu. Die Wahlpartei, der der Bürgermeister angehört, hat in keinem Fall Anspruch auf die Erstattung
  des Wahlvorschlages für den Obmann des Prüfungsausschusses, es sei denn, dass nur eine einzige Wahlpartei im Gemeinderat
  vertreten ist.“
* **§ 86a Abs 4:** „mit Zwei-Drittel-Mehrheit das Misstrauen aussprechen“; „Die Neuwahl des Obmannes ist in diesem Fall
  innerhalb von vier Wochen, vom Tag des Misstrauensbeschlusses an gerechnet, vorzunehmen“.
* **§ 101c Abs 2 und 3:** „Mit einer Geldstrafe bis zu € 750,– ist von der Bezirksverwaltungsbehörde zu bestrafen“;
  „Mit einer Geldstrafe bis zu € 1500,– ist von der Bezirksverwaltungsbehörde zu bestrafen, wer als Bürgermeister oder Mitglied
  des Gemeindevorstandes seine Amtspflichten verletzt, soweit ihnen Vorsatz oder grobe Fahrlässigkeit zur Last fällt.“
* **§ 101c Abs 4:** „Sofern nicht eine Strafbarkeit nach Abs. 3 vorliegt, unterliegen Mitglieder des Gemeinderates und
  Bürgermeister, die nicht Mitglieder des Gemeinderates sind, der in Abs. 3 festgelegten Strafe“.
* **§ 103 Abs 1:** „Wenn Umstände die Annahme rechtfertigen, daß die Gemeinde aus Gründen, die sie selbst zu vertreten hat,
  zur ordnungsgemäßen Besorgung ihrer Aufgaben außerstande ist, […] ist die Aufsichtsbehörde berechtigt, die Auflösung des
  Gemeinderates zu verfügen.“
* **§ 103 Abs 4 und 6:** „Nach der Auflösung ist innerhalb von 6 Monaten die Neuwahl des Gemeinderates auszuschreiben.“
  „dieses beträgt je Sitzung 1,5 % der Aufwandsentschädigung des Regierungskommissärs.“

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag und gibt vor dem Beginn der gelesenen Fassung `none`; frühere Fassungen sind nicht gelesen.
Bei den Strafen ist der Stichtag der Tag der Tat (§ 1 Abs 2 VStG: das günstigere spätere Recht ist nicht gerechnet).

## Lesarten

* **Ausschluss vom Vorschlagsrecht.** Die Wahlpartei des Bürgermeisters wird vor der Wahl der stimmenschwächsten
  ausgeschieden, auch wenn alle Wahlparteien dem Gemeindevorstand angehören.
* **Zweidrittelmehrheit beim Misstrauen gegen den Obmann.** § 86a Abs 4 sagt nicht, wovon; reichen die Stimmen für zwei
  Drittel aller Ausschussmitglieder, ja; reichen sie nicht für zwei Drittel der Anwesenden, nein; dazwischen `offen`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Stmk 1967‘ §§ 86a, 101c, 103):
* VwGH 17. 5. 1995, 93/01/0670 (ECLI:AT:VWGH:1995:1993010670.X05): »Bereits die ANNAHME, daß die Gemeinde zu einer
  ordnungsgemäßen Besorgung ihrer Aufgaben außerstande ist, rechtfertigt die Aufsichtsbehörde zur Auflösung des
  Gemeinderates.«
* VwGH 17. 5. 1995, 93/01/0670 (ECLI:AT:VWGH:1995:1993010670.X06): »Die Auflösung des Gemeinderates gem § 103 Abs 1 Stmk GdO
  1967 setzt voraus, daß die Voraussetzung für die Auflösung von der Gemeinde selbst zu vertreten ist.«

## Befunde

* **Sind mehrere Wahlparteien vertreten, hat die Partei des Bürgermeisters kein Vorschlagsrecht für den Obmann**
  (`buergermeisterpartei_kein_vorschlagsrecht`); ist nur eine Wahlpartei vertreten, steht es auch ihr zu.
* **Auflösung braucht eigenes Vertretenmüssen** (`aufloesung_braucht_vertretenmuessen`, VwGH 93/01/0670): Die Annahme der
  Handlungsunfähigkeit allein genügt nicht.

## Nicht modelliert

* § 86 (Aufgaben, vierteljährliche Prüfung),
  § 86a Abs 1 Sätze 3 bis 5 (Verhältniswahl der weiteren Mitglieder), Abs 2 Satz 1 (Unvereinbarkeit mit Ämtern und
  Bedienstung), Abs 5 (Fortbildung); aus Abs 4 das Wiederwahlverbot und der Übergang des Vorschlagsrechts bei Verzicht oder Ausscheiden.
* § 101d (Widmung), die Verjährung, Strafbemessung und das Verschulden nach dem VStG; § 101b (Ordnungsstrafen).
* § 103 Abs 2, 3 und 5 (Regierungskommissär und Beirat; ‚laufende oder unaufschiebbare Geschäfte‘).
* Befristete Sonderregeln zu Fristen während der COVID-19-Pandemie.
-/

-- Modultabelle: §§ 86a, 101c, 103 StmkGO (Steiermark) | `buergermeisterpartei_kein_vorschlagsrecht`, `strafe_amtspflicht`, `aufloesung_braucht_vertretenmuessen`

namespace AustrianLawLean.StmkGO.Kontrolle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der gelesenen Fassung des § 86a. -/
def beginn86a : Datum := ⟨2020, 12, 18⟩

/-- Beginn der gelesenen Fassung des § 101c. -/
def beginn101c : Datum := ⟨2025, 9, 1⟩

/-- Beginn der gelesenen Fassung des § 103. -/
def beginn103 : Datum := ⟨2019, 12, 3⟩

/-! ## § 86a: Obmann des Prüfungsausschusses -/

/-- Eine im Gemeinderat vertretene Wahlpartei: Stimmen, Vertretung im Gemeindevorstand, Partei des Bürgermeisters. -/
structure Wahlpartei where
  stimmen : Nat
  imVorstand : Bool
  buergermeister : Bool
  deriving DecidableEq, Repr

/-- Die Indizes der stimmenschwächsten Parteien unter den Kandidaten (mehrere bei Gleichstand). -/
def schwaechste (parteien : List (Nat × Wahlpartei)) : List Nat :=
  (parteien.filter (fun p => parteien.all (fun q => p.2.stimmen ≤ q.2.stimmen))).map (·.1)

/-- § 86a Abs 3: die Wahlparteien (Indizes in der Liste), denen das Vorschlagsrecht für den Obmann zusteht; mehr als eine
heißt: das Los entscheidet. Die leere Liste heißt: keine Wahlpartei vertreten. -/
def vorschlagsrechtObmann (stichtag : Datum) (parteien : List Wahlpartei) : Option (List Nat) :=
  seit beginn86a stichtag
    (let alle := (List.range parteien.length).zip parteien
     if parteien.length ≤ 1 then alle.map (·.1)
     else
       let berechtigt := alle.filter (fun p => !p.2.buergermeister)
       let aussen := berechtigt.filter (fun p => !p.2.imVorstand)
       schwaechste (if aussen.isEmpty then berechtigt else aussen))

/-- § 86a Abs 2: ausgeschlossen als Mitglied des Ausschusses ist, wer mit dem Bürgermeister oder dem Kassier bis zum zweiten
Grad verwandt oder verschwägert ist (grad: gerade Linie oder Seitenlinie), oder in Ehe, eingetragener Partnerschaft oder
Wahlkindschaft mit einer dieser Personen steht. Ehe, Partnerschaft und Wahlkindschaft schließen unabhängig vom Grad aus;
sonst ist der unmögliche grad = some 0 `offen`. -/
def ausgeschlossenVerwandtschaft (stichtag : Datum) (grad : Option Nat) (eheOderPartnerschaft wahlelternOderWahlkind : Bool) :
    Option Wertung :=
  seit beginn86a stichtag
    (if eheOderPartnerschaft || wahlelternOderWahlkind then .ja
     else match grad with
       | some 0 => .offen
       | some g => Wertung.ofBool (decide (g ≤ 2))
       | none => .nein)

/-- § 86a Abs 4: Misstrauen gegen den Obmann, ‚der durch sein Verhalten Gesetze oder Verordnungen verletzt hat‘
(gesetzesverletzung), mit Zweidrittelmehrheit (*Lesart* zur Bezugsgröße, siehe Kopf). -/
def misstrauenObmann (stichtag : Datum) (gesetzesverletzung : Wertung) (ja anwesend mitglieder : Nat) : Option Wertung :=
  seit beginn86a stichtag
    (Wertung.und gesetzesverletzung
      (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja then .offen
       else if mindestensZweiDrittel ja mitglieder then .ja
       else if mindestensZweiDrittel ja anwesend then .offen else .nein))

/-- § 86a Abs 4: Neuwahl des Obmanns innerhalb von vier Wochen ab dem Misstrauensbeschluss. -/
def neuwahlObmannRechtzeitig (beschluss wahl : Datum) : Option Wertung :=
  seit beginn86a beschluss (binnenTagen beschluss wahl 28)

/-! ## § 101c: Verwaltungsstrafen -/

/-- § 101c: die Tatbestände mit eigenem Strafrahmen. -/
inductive Tat where
  /-- Abs 1: Verordnung nach § 41 Abs 1 im selbständigen Wirkungsbereich des Landes. -/
  | verordnungLand
  /-- Abs 2 Z 1: Gemeindewappen ohne Bewilligung. -/
  | wappen
  /-- Abs 2 Z 2: Ehrung unbefugt behauptet. -/
  | ehrung
  /-- Abs 3: Amtspflichtverletzung von Bürgermeister oder Vorstandsmitglied mit Vorsatz oder grober Fahrlässigkeit. -/
  | amtspflicht
  /-- Abs 4: Akteneinsicht, Geschäftsführung, Geheimhaltung, Vertraulichkeit. -/
  | pflichtenMandatar
  /-- Abs 5: Verfügung nach § 47 Abs 3 nicht befolgt. -/
  | notverfuegung
  deriving DecidableEq, Repr

/-- § 101c: Höchstbetrag der Geldstrafe in Cent. -/
def hoechststrafe (stichtag : Datum) : Tat → Option Nat
  | .wappen | .ehrung => seit beginn101c stichtag 75000
  | _ => seit beginn101c stichtag 150000

/-- § 101c Abs 3 und 4: Welcher Absatz ist zu prüfen, wenn eine Pflichtverletzung eines Mandatars auch ein Tatbestand des
Abs 4 sein kann? Abs 4 nur, wenn keine Strafbarkeit nach Abs 3 vorliegt. Ob der Tatbestand des Abs 4 erfüllt ist (in Z 2
bis 4 teils nur vorsätzlich), prüft die Funktion nicht. -/
def zuPruefenderAbsatz (stichtag : Datum) (buergermeisterOderVorstand vorsatzOderGrobeFahrlaessigkeit : Bool) : Option Nat :=
  seit beginn101c stichtag (if buergermeisterOderVorstand && vorsatzOderGrobeFahrlaessigkeit then 3 else 4)

/-! ## § 103: Auflösung durch die Aufsichtsbehörde -/

/-- § 103 Abs 1: Ist die Aufsichtsbehörde zur Auflösung berechtigt? annahmeAusserstande: Umstände rechtfertigen die Annahme,
dass die Gemeinde ihre Aufgaben nicht ordnungsgemäß besorgen kann; selbstZuVertreten: aus Gründen, die sie selbst zu vertreten
hat. Berechtigung, keine Pflicht. -/
def aufloesungZulaessig (stichtag : Datum) (annahmeAusserstande selbstZuVertreten : Wertung) : Option Wertung :=
  seit beginn103 stichtag (Wertung.und annahmeAusserstande selbstZuVertreten)

/-- § 103 Abs 4: Ausschreibung der Neuwahl innerhalb von sechs Monaten nach der Auflösung. -/
def neuwahlAusschreibungRechtzeitig (aufloesung ausschreibung : Datum) : Option Wertung :=
  seit beginn103 aufloesung (binnenMonaten aufloesung ausschreibung 6)

/-- § 103 Abs 6: Sitzungsgeld eines Beiratsmitglieds in Cent, 1,5 % der Aufwandsentschädigung des Regierungskommissärs;
`none`, wo der Betrag kein ganzer Cent ist (Rundung nicht geregelt). -/
def sitzungsgeld (stichtag : Datum) (entschaedigungCent : Nat) : Option (Option Nat) :=
  seit beginn103 stichtag
    (if entschaedigungCent * 15 % 1000 = 0 then some (entschaedigungCent * 15 / 1000) else none)

/-! ## Sätze -/

/-- § 86a Abs 3, Beispiele: die stimmenschwächste Partei außerhalb des Vorstands; sitzen alle im Vorstand, die
stimmenschwächste der übrigen. -/
theorem obmann_stimmenschwaechste :
    vorschlagsrechtObmann ⟨2026, 3, 1⟩ [⟨500, true, true⟩, ⟨300, false, false⟩, ⟨100, false, false⟩] = some [2] ∧
    vorschlagsrechtObmann ⟨2026, 3, 1⟩ [⟨100, true, true⟩, ⟨300, true, false⟩, ⟨200, true, false⟩] = some [2] ∧
    vorschlagsrechtObmann ⟨2026, 3, 1⟩ [⟨100, true, true⟩, ⟨200, false, false⟩, ⟨200, false, false⟩] = some [1, 2] := by
  decide +kernel

/-- § 86a Abs 3: Sind mindestens zwei Wahlparteien vertreten, gehört jede Partei mit Vorschlagsrecht nicht dem
Bürgermeister. -/
theorem buergermeisterpartei_kein_vorschlagsrecht (stichtag : Datum) (parteien : List Wahlpartei) (r : List Nat)
    (h : 2 ≤ parteien.length) (hr : vorschlagsrechtObmann stichtag parteien = some r) :
    ∀ i ∈ r, ∃ p, (i, p) ∈ (List.range parteien.length).zip parteien ∧ p.buergermeister = false := by
  intro i hi
  have h1 : ¬ parteien.length ≤ 1 := by omega
  unfold vorschlagsrechtObmann seit at hr
  split at hr
  case isFalse => simp at hr
  case isTrue =>
    simp only [Option.some.injEq] at hr
    subst hr
    simp only [schwaechste, List.mem_map, List.mem_filter] at hi
    obtain ⟨⟨j, p⟩, ⟨hm, _⟩, rfl⟩ := hi
    refine ⟨p, ?_⟩
    split at hm
    · rw [List.mem_filter] at hm
      exact ⟨hm.1, by simpa using hm.2⟩
    · rw [List.mem_filter, List.mem_filter] at hm
      exact ⟨hm.1.1, by simpa using hm.1.2⟩

/-- § 86a Abs 3 Satz 5: nur eine Partei vertreten, dann auch die des Bürgermeisters. -/
example : vorschlagsrechtObmann ⟨2026, 3, 1⟩ [⟨500, true, true⟩] = some [0] := by decide +kernel

/-- § 86a Abs 2: zweiter Grad schließt aus, dritter nicht; Ehe unabhängig vom Grad. -/
example : ausgeschlossenVerwandtschaft ⟨2026, 3, 1⟩ (some 2) false false = some .ja ∧
    ausgeschlossenVerwandtschaft ⟨2026, 3, 1⟩ (some 3) false false = some .nein ∧
    ausgeschlossenVerwandtschaft ⟨2026, 3, 1⟩ none true false = some .ja ∧
    ausgeschlossenVerwandtschaft ⟨2026, 3, 1⟩ (some 0) false false = some .offen ∧
    ausgeschlossenVerwandtschaft ⟨2026, 3, 1⟩ (some 0) true false = some .ja := by decide +kernel

/-- § 86a Abs 4: bei 5 Mitgliedern reichen 4; 3 von 4 Anwesenden lassen es offen, 2 von 4 nicht. -/
example : misstrauenObmann ⟨2026, 3, 1⟩ .ja 4 5 5 = some .ja ∧ misstrauenObmann ⟨2026, 3, 1⟩ .ja 3 4 5 = some .offen ∧
    misstrauenObmann ⟨2026, 3, 1⟩ .ja 2 4 5 = some .nein ∧ misstrauenObmann ⟨2026, 3, 1⟩ .nein 5 5 5 = some .nein := by
  decide +kernel

/-- § 86a Abs 4: vier Wochen ab Montag, dem 4. Jänner 2027. -/
example : neuwahlObmannRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    neuwahlObmannRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = some .nein := by decide +kernel

/-- § 101c: 1500 Euro für Amtspflichtverletzungen, 750 Euro für Wappen und Ehrung (Beträge in Cent). -/
theorem strafe_amtspflicht :
    hoechststrafe ⟨2026, 3, 1⟩ .amtspflicht = some 150000 ∧ hoechststrafe ⟨2026, 3, 1⟩ .wappen = some 75000 ∧
    hoechststrafe ⟨2026, 3, 1⟩ .ehrung = some 75000 ∧ hoechststrafe ⟨2026, 3, 1⟩ .pflichtenMandatar = some 150000 := by
  decide +kernel

/-- § 101c: Vor dem Beginn der gelesenen Fassung sagt das Modell nichts. -/
theorem strafe_erst_ab_fassung :
    hoechststrafe ⟨2025, 8, 31⟩ .amtspflicht = none ∧ hoechststrafe ⟨2025, 9, 1⟩ .amtspflicht = some 150000 := by
  decide +kernel

/-- § 101c Abs 4: ohne Vorsatz oder grobe Fahrlässigkeit bleibt auch für den Bürgermeister nur Abs 4. -/
example : zuPruefenderAbsatz ⟨2026, 3, 1⟩ true true = some 3 ∧ zuPruefenderAbsatz ⟨2026, 3, 1⟩ true false = some 4 ∧
    zuPruefenderAbsatz ⟨2026, 3, 1⟩ false true = some 4 := by decide +kernel

/-- Ausgewiesen (entfaltet nur `aufloesungZulaessig`). § 103 Abs 1: Die Annahme reicht (VwGH 93/01/0670), aber ohne eigenes Vertretenmüssen nicht. -/
theorem aufloesung_braucht_vertretenmuessen :
    aufloesungZulaessig ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧ aufloesungZulaessig ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    aufloesungZulaessig ⟨2026, 3, 1⟩ .nein .offen = some .nein ∧ aufloesungZulaessig ⟨2026, 3, 1⟩ .ja .offen = some .offen := by
  decide +kernel

/-- § 103 Abs 4: sechs Monate nach dem 4. Jänner 2027 enden am Sonntag, dem 4. Juli 2027; der folgende Montag ist offen. -/
example : neuwahlAusschreibungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ = some .ja ∧
    neuwahlAusschreibungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = some .offen ∧
    neuwahlAusschreibungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel

/-- § 103 Abs 6: 1,5 % von 4 000 Euro sind 60 Euro. -/
example : sitzungsgeld ⟨2026, 3, 1⟩ 400000 = some (some 6000) ∧ sitzungsgeld ⟨2026, 3, 1⟩ 100 = some none := by decide +kernel

/-- Vor dem Beginn der gelesenen Fassung sagt das Modell nichts. -/
example : hoechststrafe ⟨2025, 8, 31⟩ .wappen = none ∧ misstrauenObmann ⟨2020, 12, 17⟩ .ja 4 5 5 = none ∧
    aufloesungZulaessig ⟨2019, 12, 2⟩ .ja .ja = none := by decide +kernel

end AustrianLawLean.StmkGO.Kontrolle
