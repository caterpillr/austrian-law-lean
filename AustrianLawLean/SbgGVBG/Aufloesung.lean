import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Auflösung, Anfechtung, Ausbildungskosten

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
26. Dezember 2026.

**§ 114 Gem-VBG (LSB40031479, in Kraft seit 16. Juli 2026).** Abs 2: „Während der Probezeit kann das Dienstverhältnis von
jedem Vertragsteil jederzeit gelöst werden.“ Abs 3: „Eine entgegen den Vorschriften des § 116 ausgesprochene Kündigung ist
rechtsunwirksam. Eine entgegen den Vorschriften des § 119 ausgesprochene Entlassung gilt als Kündigung, wenn der angeführte
Auflösungsgrund einen Kündigungsgrund im Sinn des § 116 darstellt; liegt auch kein Kündigungsgrund vor, ist die
ausgesprochene Entlassung rechtsunwirksam.“ Abs 5: Vor Beginn einer Ausbildung kann der Ersatz der Ausbildungskosten
vereinbart werden, wenn sie „50 % des Gehaltes eines Gemeindebeamten der Dienstklasse V, Gehaltsstufe 2, übersteigen.“ Der
Ersatz „reduziert sich für jeden vollendeten Monat, den das Dienstverhältnis nach der Beendigung der Ausbildung gedauert
hat, um ein Achtundvierzigstel.“ Er entfällt, wenn die Gemeinde aus den in § 116 Abs 2 Z 2, 5 und 7 angeführten Gründen
gekündigt hat oder die oder der Bedienstete aus den in § 119 Abs 5 angeführten wichtigen Gründen ausgetreten ist.

**§ 116 Gem-VBG (LSB40031481, in Kraft seit 1. August 2026).** Abs 2: Kündigungsgründe „insbesondere“, darunter Z 7: Änderung
von Arbeitsumfang, Organisation oder Bedingungen, „es sei denn, dass das Dienstverhältnis der oder des Vertragsbediensteten
durch die Kündigung in einem Zeitpunkt enden würde, in dem sie bzw er das 50. Lebensjahr vollendet und bereits zehn Jahre in
diesem Dienstverhältnis zugebracht hat“. Abs 5: Bei Geltung des Gemeinde-Personalvertretungsgesetzes kann eine Kündigung der
Gemeinde „nur innerhalb von sechs Monaten, gerechnet ab dem Zugang, vor Gericht angefochten werden.“ Abs 6: Sie erfolgt
„jedenfalls dann rechtzeitig, wenn sie unter Angabe von Gründen spätestens binnen sechs Wochen ab Bekanntwerden aller
maßgeblichen Kündigungsgründe ausgesprochen wird.“

**§ 118 Gem-VBG (LSB40016153, in Kraft seit 1. Juni 2014).** Abs 1 und 2: Während der Kündigungsfrist ist auf begründeten
Antrag Sonderurlaub zur Arbeitssuche zu gewähren, bei Kündigung durch die oder den Bediensteten oder nach § 116 Abs 2 Z 1,
3 und 6 wöchentlich „mindestens ein Zehntel der regelmäßigen Wochendienstzeit, ansonsten wöchentlich mindestens ein Fünftel“.
Abs 3: kein Anspruch bei Pensionsanspruch aus der gesetzlichen Pensionsversicherung.

**§ 119 Gem-VBG (LSB40026973, in Kraft seit 1. Jänner 2023).** Abs 2a: „Die Entlassung gemäß Abs 2 ist unverzüglich nach
Kenntnis des konkreten Entlassungsgrundes auszusprechen. Sie gilt jedenfalls dann als unverzüglich, wenn sie spätestens
binnen vier Werktagen ab Bekanntwerden des konkreten Entlassungsgrundes ausgesprochen wird.“ Abs 3: Ein Strafurteil mit
Amtsverlust löst das Dienstverhältnis mit Rechtskraft auf. Abs 4: ebenso bei vorbehaltener Verwendung der Verlust der
österreichischen Staatsbürgerschaft, sonst der Wegfall des Erfordernisses nach § 8 Abs 1 Z 1 lit b. Abs 5: Austritt
„insbesondere“ bei Dienstunfähigkeit oder wenn die Dienstleistung ohne Gesundheitsschaden nicht fortgesetzt werden kann.
Abs 6: „§ 116 Abs 5 gilt sinngemäß mit der Maßgabe, dass die Frist für die Anfechtung der Entlassung drei Monate, gerechnet
ab dem Zugang, beträgt.“

## Geltungsbeginn

Die Funktionen mit einem Datum geben vor der gelesenen Fassung `none` (bei `urteilLoestAuf` und `verlustLoestAuf` zählt der Tag
der Frage; `entlassungsFolge` hat kein Datum und gilt für die gelesene Fassung): § 114 seit 16. Juli 2026, § 116 seit 1. August 2026, § 118 seit 1. Juni 2014, § 119 seit 1. Jänner 2023. Die
früheren Fassungen des § 116 sind nicht gelesen. Zu § 114 Abs 5 sind zwei gelesen: Die am 1. Juli 2026 geltende (LSB40026970)
hat dieselbe Kürzung um Achtundvierzigstel; die am 1. Juni 2022 geltende (LSB40016151) kannte keine monatliche Kürzung, der
Ersatz entfiel erst mehr als fünf Jahre nach der Ausbildung. Das Modell rechnet nur die Fassung ab 16. Juli 2026.

## Lesarten

* **Anfechtungsfristen (§ 116 Abs 5, § 119 Abs 6):** Monatsfristen ab Zugang, deren Ende nach Art 5 EuFrÜb und § 903 ABGB auf
  den nächsten Werktag rückt (`Grundlagen.Fristende`, `Regel.zivilrecht`). Ist der Karfreitag maßgeblich, bleibt das Ende
  offen. Ob die Frist eine materielle ist, sagt der Text nicht (*Lesart*).
* **„Jedenfalls rechtzeitig“ (§ 116 Abs 6, § 119 Abs 2a):** Ein sicherer Hafen: Innerhalb der Frist `ja`, danach `offen`,
  nie `nein`. Die vier Werktage sind als Zahl der verstrichenen Werktage eingegeben.
* **Sechs Wochen:** Der 42. Tag nach dem Bekanntwerden ist der letzte Tag des sicheren Hafens; eine Verschiebung wegen
  Wochenende oder Feiertag wird nicht gerechnet (dann `offen`, was nur vorsichtiger ist).
* **Kostenersatz (Abs 5):** Der Betrag wird nach unten auf ganze Cent gerundet (*Lesart*). Die Staffel reicht bis zum
  48. vollendeten Monat.
* **Z 7 und Z 8:** Z 7 schließt nur die Berufung auf Z 7 aus; weitere Gründe bleiben („insbesondere“).

## Befunde

* **Ausbildungskosten sinken monatlich (`sbg_ausbildung_monoton`, `sbg_ausbildung_staffel`):** Der Ersatz steigt mit der
  Dauer nie; an den Beispielwerten ist er je vollendetem Monat um ein Achtundvierzigstel kleiner und nach 48 Monaten null.
* **Sichere Häfen sind keine Fristen (`sbg_gvbg_sechs_wochen_grenze`):** Nach Ablauf der sechs Wochen sagt der Satz nicht, dass die
  Kündigung verspätet ist.

## Rechtsprechung

Abfragen (RIS, 26. 12. 2026), Entscheidungstexte der Justiz: ‚Gemeinde-Vertragsbedienstetengesetz Entlassung‘ (18 Treffer),
‚… Kündigung Salzburg‘ (3), ‚… Urlaub Erkrankung‘ (0), ‚Gemeindevertragsbedienstetengesetz Ausbildungskosten‘ (1, anderes Land);
Rechtssätze zu ‚Stmk GVBG §35‘, ‚Sbg Gem-VBG §116‘ und ‚§119‘: keine Treffer. Die Treffer wurden nur auf Fundstellen zu den
modellierten Bestimmungen durchsucht. OGH 9ObA53/08x (ECLI:AT:OGH0002:2009:009OBA00053.08X.0804.000) wendet zu § 116 Abs 2 Z 1 die
Rechtsprechung zum wortgleichen § 32 Abs 2 Z 1 VBG 1948 an und hält eine dem § 116 widersprechende Kündigung nach § 114 Abs 3
für unwirksam. OGH 9ObA9/17i (ECLI:AT:OGH0002:2017:009OBA00009.17I.0228.000) betraf die Verlängerung einer Probezeit
(§§ 10a, 114 Abs 2); sie ist hier nicht modelliert.

## Nicht modelliert

* § 114 Abs 1 (Endigungsarten), Abs 2 (jederzeitige Lösung während der Probezeit ohne Rechengröße), Abs 4 (§ 84 Abs 3), Abs 6 (Ermittlung der Ausbildungskosten; die Kosten sind Eingabe).
* § 116 Abs 1 (Form und Begründung: `SbgGVBG.Dienstverhaeltnis`), Abs 2 Z 1 bis 6, 8, 9, 9a und 10 (Wertungen ohne
  Rechengröße), Abs 3.
* § 119 Abs 1 und 2 (Entlassungsgründe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 114, 116 Abs 2 Z 7, Abs 5, 6, 118, 119 Gem-VBG (Salzburg) | `sbg_ausbildung_monoton`, `sbg_gvbg_sechs_wochen_grenze`

namespace AustrianLawLean.SbgGVBG.Aufloesung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 114 Abs 3 Satz 1: Kündigung entgegen § 116. -/
def kuendigungWirksamkeit (stichtag : Datum) (entgegenParagraph116 : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 7, 16⟩ then none
  else match entgegenParagraph116 with
    | .ja => some .nein
    | .offen => some .offen
    | .nein => none

/-- Folge einer ausgesprochenen Entlassung. -/
inductive Entlassung where
  | entlassung
  | kuendigung
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- § 114 Abs 3 Satz 2. -/
def entlassungsFolge (gerechtfertigt kuendigungsgrund : Wertung) : Entlassung :=
  match gerechtfertigt, kuendigungsgrund with
  | .ja, _ => .entlassung
  | .offen, _ => .offen
  | .nein, .ja => .kuendigung
  | .nein, .nein => .unwirksam
  | .nein, .offen => .offen

/-- Art des Endes, für das § 114 Abs 5 den Ersatz vorsieht oder ausschließt. -/
inductive Ende where
  | einvernehmlich
  /-- Kündigung durch die Gemeinde; `privilegiert`: aus Gründen des § 116 Abs 2 Z 2, 5 oder 7. -/
  | kuendigungGemeinde (privilegiert : Bool)
  | kuendigungBediensteter
  /-- Austritt; `wichtigerGrund`: aus Gründen des § 119 Abs 5. -/
  | austritt (wichtigerGrund : Bool)
  | entlassung
  /-- Vorzeitige Auflösung nach § 119 Abs 3 oder 4 (Amtsverlust, Wegfall eines Erfordernisses). -/
  | amtsverlustOderWegfall
  /-- Zeitablauf und Übertritt: keine der in Abs 5 genannten Endigungsarten. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 114 Abs 5: Ersatz der Ausbildungskosten in Cent. `vereinbartCent` ist der vor Beginn der Ausbildung vereinbarte Betrag
(„ganz oder teilweise“; 0: nichts vereinbart), `schwelleCent` die Hälfte des Gehaltsansatzes, `monateNachher` die vollendeten
Monate vom Ende der Ausbildung bis zum Ende des Dienstverhältnisses. `none` vor dem 16. Juli 2026. -/
def ausbildungsErsatz (stichtag : Datum) (vereinbartCent kostenCent schwelleCent monateNachher : Nat)
    (ende : Ende) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 7, 16⟩ then none
  else some <|
    if kostenCent ≤ schwelleCent then 0
    else match ende with
      | .sonst => 0
      | .kuendigungGemeinde true => 0
      | .austritt true => 0
      | _ => min vereinbartCent kostenCent * (48 - min monateNachher 48) / 48

/-- § 116 Abs 2 Z 7: Trägt die Z 7? `alterMonate` und `dienstMonate` beziehen sich auf den Tag, an dem das Dienstverhältnis
durch die Kündigung enden würde. -/
def organisationsgrund (stichtag : Datum) (notwendig : Wertung) (alterMonate dienstMonate : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 8, 1⟩ then none
  else if 600 ≤ alterMonate ∧ 120 ≤ dienstMonate then some .nein
  else some notwendig

/-- § 116 Abs 6: sicherer Hafen für die Rechtzeitigkeit der Kündigung mit Gründen. `none` vor dem 1. 8. 2026 und bei einer
Kündigung vor dem Bekanntwerden. -/
def rechtzeitigGekuendigt (stichtag bekannt kuendigung : Datum) (mitGruenden : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 8, 1⟩ || Datum.lt kuendigung bekannt then none
  else if mitGruenden && Datum.le kuendigung (Datum.plusTage bekannt 42) then some .ja
  else some .offen

/-- § 116 Abs 5 und § 119 Abs 6: Ist eine Anfechtung am Tag `erhebung` noch rechtzeitig? `monate`: sechs bei Kündigung, drei
bei Entlassung. `offen` für Tage vor 2000 und für eine Erhebung vor dem Zugang. -/
def anfechtungRechtzeitig (k : Fristkalender) (zugang erhebung : Datum) (monate : Nat) : Wertung :=
  if Datum.lt zugang ⟨2000, 1, 1⟩ ∨ Datum.lt erhebung zugang then .offen
  else (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate zugang monate))).rechtzeitig (Datum.toTag erhebung)

/-- § 116 Abs 5: Kündigung durch die Gemeinde; nur für Bedienstete, auf die das Gemeinde-Personalvertretungsgesetz anzuwenden
ist (sonst `none`). -/
def kuendigungAnfechtbar (k : Fristkalender) (personalvertretung : Bool) (zugang erhebung : Datum) : Option Wertung :=
  if Datum.lt zugang ⟨2026, 8, 1⟩ ∨ personalvertretung = false then none
  else some (anfechtungRechtzeitig k zugang erhebung 6)

/-- § 119 Abs 6: Anfechtung der Entlassung, drei Monate. -/
def entlassungAnfechtbar (k : Fristkalender) (personalvertretung : Bool) (zugang erhebung : Datum) : Option Wertung :=
  if Datum.lt zugang ⟨2023, 1, 1⟩ ∨ personalvertretung = false then none
  else some (anfechtungRechtzeitig k zugang erhebung 3)

/-- § 119 Abs 2a: sicherer Hafen von vier Werktagen nach Bekanntwerden. -/
def unverzueglich (stichtag : Datum) (werktageSeitKenntnis : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else some (if werktageSeitKenntnis ≤ 4 then .ja else .offen)

/-- § 118: wöchentlich mindestens zu gewährender Sonderurlaub in Zehntelstunden (`wochenstunden` regelmäßige
Wochendienstzeit). `bediensteterOderZ136`: Kündigung durch die oder den Bediensteten oder nach § 116 Abs 2 Z 1, 3 oder 6. -/
def sonderurlaubZehntel (stichtag : Datum) (antragBegruendet bediensteterOderZ136 pensionsanspruch : Bool)
    (wochenstunden : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2014, 6, 1⟩ then none
  else some <|
    if antragBegruendet = false ∨ pensionsanspruch = true then 0
    else if bediensteterOderZ136 then wochenstunden else 2 * wochenstunden

/-- § 119 Abs 3: Ein Urteil mit Amtsverlust löst das Dienstverhältnis mit Rechtskraft auf. -/
def urteilLoestAuf (tag : Datum) (rechtskraft : Option Datum) (amtsverlustFolge : Bool) : Option Bool :=
  if Datum.lt tag ⟨2023, 1, 1⟩ then none
  else some (amtsverlustFolge && rechtskraft.any fun r => Datum.le r tag)

/-- § 119 Abs 4: Wegfall der Staatsbürgerschaft oder des Erfordernisses nach § 8 Abs 1 Z 1 lit b. `verlustOesterreich` und
`erfordernisWeggefallen` beziehen sich auf die jeweilige Z. -/
def verlustLoestAuf (tag : Datum) (vorbehalteneVerwendung verlustOesterreich erfordernisWeggefallen : Bool) : Option Bool :=
  if Datum.lt tag ⟨2023, 1, 1⟩ then none
  else some (if vorbehalteneVerwendung then verlustOesterreich else erfordernisWeggefallen)

/-- § 119 Abs 5 („insbesondere“): Austrittsgrund. -/
def austrittsgrund (stichtag : Datum) (dienstunfaehig gesundheitsschaden : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else some (if dienstunfaehig || gesundheitsschaden then .ja else .offen)

/-! ## Sätze -/

/-- § 114 Abs 3: die Ausgänge der unberechtigten Entlassung. -/
theorem sbg_entlassung_dreistufig :
    entlassungsFolge .ja .nein = .entlassung ∧ entlassungsFolge .nein .ja = .kuendigung ∧
    entlassungsFolge .nein .nein = .unwirksam ∧ entlassungsFolge .nein .offen = .offen ∧
    entlassungsFolge .offen .nein = .offen ∧
    kuendigungWirksamkeit ⟨2027, 1, 1⟩ .ja = some .nein ∧ kuendigungWirksamkeit ⟨2027, 1, 1⟩ .nein = none ∧
    kuendigungWirksamkeit ⟨2026, 7, 15⟩ .ja = none := by
  decide

/-- § 114 Abs 5: volle 48 000 Cent nach 0 Monaten, die Hälfte nach 24, ein Achtundvierzigstel nach 47, nichts ab 48. -/
theorem sbg_ausbildung_staffel :
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 .einvernehmlich = some 48000 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 24 .kuendigungBediensteter = some 24000 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 47 .entlassung = some 1000 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 48 .entlassung = some 0 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 48000 0 .einvernehmlich = some 0 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 0 48000 10000 0 .einvernehmlich = some 0 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 (.kuendigungGemeinde true) = some 0 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 (.kuendigungGemeinde false) = some 48000 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 (.austritt true) = some 0 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 (.austritt false) = some 48000 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 .sonst = some 0 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 24000 48000 10000 24 .einvernehmlich = some 12000 ∧
    ausbildungsErsatz ⟨2027, 1, 1⟩ 48000 48000 10000 0 .amtsverlustOderWegfall = some 48000 ∧
    ausbildungsErsatz ⟨2026, 7, 15⟩ 48000 48000 10000 0 .einvernehmlich = none := by
  decide

/-- § 114 Abs 5: Der Ersatz wird mit jedem weiteren Monat nicht größer. -/
theorem sbg_ausbildung_monoton (s : Datum) (v k w m n : Nat) (e : Ende) (hmn : m ≤ n)
    (x y : Nat) (hx : ausbildungsErsatz s v k w m e = some x) (hy : ausbildungsErsatz s v k w n e = some y) : y ≤ x := by
  have key : ∀ a : Nat, min v k * (48 - min n 48) / 48 ≤ min v k * (48 - min m 48) / 48 := fun _ =>
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  unfold ausbildungsErsatz at hx hy
  split at hx
  · exact absurd hx (by simp)
  · rename_i hs
    rw [ite_eq_right hs] at hy
    injection hx with hx
    injection hy with hy
    subst hx hy
    split
    · exact Nat.le_refl _
    · split <;> first
        | exact Nat.le_refl _
        | exact key 0

/-- Beispiel: Anwendung zwischen dem 12. und dem 24. Monat. -/
example : (24000 : Nat) ≤ 36000 :=
  sbg_ausbildung_monoton ⟨2027, 1, 1⟩ 48000 48000 10000 12 24 .einvernehmlich (by decide) 36000 24000 (by decide) (by decide)

/-- § 116 Abs 2 Z 7: ab 50 Jahren und zehn Dienstjahren zugleich trägt die Z 7 nicht; fehlt eines, kommt es auf die
Notwendigkeit an. -/
theorem sbg_organisationsgrund_grenze :
    organisationsgrund ⟨2027, 1, 1⟩ .ja 600 120 = some .nein ∧ organisationsgrund ⟨2027, 1, 1⟩ .ja 599 120 = some .ja ∧
    organisationsgrund ⟨2027, 1, 1⟩ .ja 600 119 = some .ja ∧ organisationsgrund ⟨2027, 1, 1⟩ .offen 600 119 = some .offen ∧
    organisationsgrund ⟨2026, 7, 31⟩ .ja 600 120 = none := by
  decide

/-- § 116 Abs 6: am 42. Tag sicher rechtzeitig, am 43. offen (nicht „verspätet“), ohne Gründe offen. -/
theorem sbg_gvbg_sechs_wochen_grenze :
    rechtzeitigGekuendigt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ true = some .ja ∧
    rechtzeitigGekuendigt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 13⟩ true = some .offen ∧
    rechtzeitigGekuendigt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ false = some .offen ∧
    rechtzeitigGekuendigt ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ true = none := by
  decide +kernel

/-- § 119 Abs 2a: vier Werktage sicher, fünf offen. -/
theorem sbg_vier_werktage :
    unverzueglich ⟨2027, 1, 1⟩ 4 = some .ja ∧ unverzueglich ⟨2027, 1, 1⟩ 5 = some .offen ∧
    unverzueglich ⟨2022, 12, 31⟩ 0 = none := by
  decide

/-- § 116 Abs 5 und § 119 Abs 6: Zugang am 4. Jänner 2027, sechs Monate bis Sonntag, 4. Juli 2027, das Ende rückt auf Montag,
5. Juli; drei Monate bis Sonntag, 4. April, auf Montag, 5. April. -/
theorem sbg_anfechtung_grenzen :
    kuendigungAnfechtbar (argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = some .ja ∧
    kuendigungAnfechtbar (argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = some .nein ∧
    kuendigungAnfechtbar (argKalender .nein) false ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = none ∧
    entlassungAnfechtbar (argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = some .ja ∧
    entlassungAnfechtbar (argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ = some .nein ∧
    entlassungAnfechtbar (argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = some .offen := by
  decide +kernel

/-- § 118: Selbstkündigung ein Zehntel, sonst ein Fünftel der Wochendienstzeit (in Zehntelstunden: 40 Stunden sind 4 bzw. 8
Stunden); ohne begründeten Antrag oder mit Pensionsanspruch nichts. -/
theorem sbg_arbeitssuche :
    sonderurlaubZehntel ⟨2027, 1, 1⟩ true true false 40 = some 40 ∧
    sonderurlaubZehntel ⟨2027, 1, 1⟩ true false false 40 = some 80 ∧
    sonderurlaubZehntel ⟨2027, 1, 1⟩ false false false 40 = some 0 ∧
    sonderurlaubZehntel ⟨2027, 1, 1⟩ true false true 40 = some 0 ∧
    sonderurlaubZehntel ⟨2014, 5, 31⟩ true false false 40 = none := by
  decide

/-- § 119 Abs 3 bis 5: Urteil erst ab Rechtskraft; Staatsbürgerschaft nur bei vorbehaltener Verwendung. -/
theorem sbg_aufloesung_von_selbst :
    urteilLoestAuf ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) true = some true ∧
    urteilLoestAuf ⟨2027, 2, 28⟩ (some ⟨2027, 3, 1⟩) true = some false ∧
    urteilLoestAuf ⟨2027, 3, 1⟩ none true = some false ∧
    verlustLoestAuf ⟨2027, 1, 1⟩ true true false = some true ∧ verlustLoestAuf ⟨2027, 1, 1⟩ true false true = some false ∧
    verlustLoestAuf ⟨2027, 1, 1⟩ false true false = some false ∧ verlustLoestAuf ⟨2027, 1, 1⟩ false false true = some true ∧
    austrittsgrund ⟨2027, 1, 1⟩ false true = some .ja ∧ austrittsgrund ⟨2027, 1, 1⟩ false false = some .offen := by
  decide

end AustrianLawLean.SbgGVBG.Aufloesung
