import AustrianLawLean.VersVG.Leben

/-!
# Rücktritt von Lebensversicherungen aus den Jahren 1994 bis 2018 (§ 165a VersVG alt, § 176 Abs 1a VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 165a: 1994 (`NOR12026603`), 1997 (`NOR12039291`), Oktober 2004 (`NOR40052489`), 2007 (`NOR40078521`), Juli 2012 (`NOR40138469`), 2016 (`NOR40168845`), Oktober 2018 (`NOR40200794`). § 176 Abs 1a (`NOR40244231`, 2019 bis Juli 2022 `NOR40204675`).

Wer eine Lebensversicherung abschließt, kann ohne Grund zurücktreten. Für Verträge bis Ende 2018 steht das im alten § 165a, der dafür weiter gilt (§ 191c Abs 22).

* **Frist:** 30 Tage. Bei Verträgen von 1997 bis September 2004 nur zwei Wochen.
* **Ohne richtige Belehrung läuft die Frist nicht.** Dann ist der Rücktritt auch nach vielen Jahren möglich, sogar wenn der Vertrag schon beendet und ausgezahlt ist.
* **Nicht jeder Fehler zählt.** Es kommt darauf an, ob der Fehler den Rücktritt wirklich erschwert hat.
* **Zurück gibt es die Prämien,** ohne Versicherungssteuer und ohne den Teil für den Todesfallschutz. Was schon ausgezahlt wurde, wird abgezogen. Zinsen gibt es meist nur für die letzten drei Jahre vor der Klage.
* **Kein Rücktritt** bei Gruppenverträgen und bei Verträgen bis sechs Monate.

Verträge ab 2019: `VersVG.Beendigung`. Das zweite alte Rücktrittsrecht, wenn Unterlagen fehlten: `VersVG.RuecktrittAlt`.

## Rechtsprechung

Abfrage wie in `VersVG.Leben`.

* **OGH RS0130376** (`ECLI:AT:OGH0002:2015:RS0130376`): Eine falsche Angabe zur Dauer der Frist gibt dem Kunden »ein unbefristetes Rücktrittsrecht«. Ob der Fehler der Grund für den späten Rücktritt war, spielt keine Rolle (Beisatz T1, 7 Ob 193/20p).
* **OGH RS0132887** (`ECLI:AT:OGH0002:2019:RS0132887`), **RS0133031** (`ECLI:AT:OGH0002:2020:RS0133031`), **RS0132997** (`ECLI:AT:OGH0002:2020:RS0132997`): Kleinere Fehler schaden nicht: ein ungenauer Beginn der Frist, die fehlende Adresse des Versicherers in der Belehrung, der Wunsch nach einer schriftlichen Erklärung.
* **OGH RS0133738** (`ECLI:AT:OGH0002:2021:RS0133738`): Eine Belehrung nach deutschem Recht mit anderen Begriffen erschwert den Rücktritt und zählt nicht.
* **OGH RS0133797** (`ECLI:AT:OGH0002:2021:RS0133797`): Eine richtige Belehrung erst in der Polizze genügt.
* **OGH 7 Ob 83/26w** (`ECLI:AT:OGH0002:2026:0070OB00083.26W.0917.000`, zu Verträgen von 2020 und dem neuen § 5c): Nennen Antrag und Polizze verschiedene Fristen, zählt das nicht als Belehrung, solange der Versicherer den Fehler nicht richtigstellt. Dort holte er die Belehrung Monate später nach und sagte dazu, dass die erste falsch war; damit lief die Frist. Für den alten § 165a hatte der OGH diese Frage davor offen gelassen.
* **OGH RS0132998** (`ECLI:AT:OGH0002:2020:RS0132998`), **RS0133027** (`ECLI:AT:OGH0002:2020:RS0133027`): Der Rücktritt ist auch nach dem Ende des Vertrags und der Auszahlung möglich. Er verjährt nicht drei Jahre nach dem Abschluss.
* **OGH 7 Ob 10/20a** (`ECLI:AT:OGH0002:2021:E127891`), nach EuGH C-355/18 (Rust-Hackner): Nur den Rückkaufswert zu zahlen, genügt nach einem Rücktritt nicht. Zinsen, die »mehr als drei Jahre vor der Klagseinbringung« fällig waren, sind verjährt. Ausnahme: Der Vertrag passte schon beim Abschluss nicht zum Kunden, und die Verjährung hielt ihn vom Rücktritt ab.
* **OGH RS0133271** (`ECLI:AT:OGH0002:2020:RS0133271`), **RS0133370** (`ECLI:AT:OGH0002:2020:RS0133370`): Versicherungssteuer und Risikoprämie bekommt der Kunde nicht zurück.
* **OGH RS0133371** (`ECLI:AT:OGH0002:2020:RS0133371`): Verluste des Fonds trägt der Versicherer, ebenso seine Kosten für Verwaltung und Abschluss.
* **OGH 7 Ob 156/25d** (`ECLI:AT:OGH0002:2026:0070OB00156.25D.0415.000`): Wurde der Vertrag später geändert und dabei falsch belehrt, kann daraus höchstens ein Rücktritt von der Änderung folgen, nicht vom ganzen Vertrag.
* **OGH RS0135320** (`ECLI:AT:OGH0002:2024:RS0135320`): Ob es bei einer späteren Änderung überhaupt ein Rücktrittsrecht gibt, wollte der OGH vom EuGH wissen. Die Anfrage wurde zurückgezogen, die Frage ist offen.

## Befunde

* **Ein Vertrag aus dem Jahr 2005 kann heute noch wegfallen** (`versvg_leben_alt_ohne_belehrung`), wenn die Belehrung fehlte oder eine zu kurze Frist nannte.
* **Holt der Versicherer die Belehrung nach, kann es eilig werden** (`versvg_leben_alt_nachholen`): Dann kann eine kurze Frist laufen, je nach Vertragsjahr zwei Wochen oder 30 Tage. Ob das bei diesen alten Verträgen gilt, ist nicht entschieden.
* **2019 bis 2022 stand anderes im Gesetz** (§ 176 Abs 1a in der alten Fassung): In den ersten fünf Jahren gab es feste, zum Teil kleinere Beträge. Das wurde rückwirkend beseitigt, für alle Rücktritte nach dem 31. Dezember 2018 (§ 191c Abs 24).
* **Verluste bleiben beim Versicherer** (`versvg_leben_alt_rueckzahlung`): Der Kunde bekommt seine Prämien auch dann zurück, wenn der Fonds stark gefallen ist.

## Auslegung

* **Wer Verbraucher ist:** Seit Juli 2012 verlangt § 165a Abs 2a die Belehrung nur gegenüber Verbrauchern. Für andere Kunden ist nach Ablauf der Frist `offen`, ob eine fehlende Belehrung hilft. Für Verbraucher mit älteren Verträgen folgt es aus RS0130376.
* **Verträge von 1994 bis 1996:** Damals gab es das Recht nur gegenüber Versicherern ohne Niederlassung in Österreich. Ob eine fehlende Belehrung schadet, ist `offen`.
* **Nachgeholte Belehrung:** 7 Ob 83/26w betraf den neuen § 5c. Ob dasselbe für § 165a gilt, ist nicht entschieden, auch wenn der OGH mit denselben Vorgaben der EU begründet. In der neuen Frist ist der Rücktritt jedenfalls möglich, danach ist er `offen`. Nachgeholt ist eine Belehrung, die erst nach der Nachricht vom Vertrag kam.
* **Absenden:** § 165a sagt nicht, ob es genügt, den Rücktritt am letzten Tag abzuschicken. Kommt er erst nach der Frist an, ist es `offen`.
* **Form:** § 165a verlangt keine.
* **Beträge** in Cent.

## Zeitlicher Bereich

Verträge vom 1. Jänner 1994 bis zum 31. Dezember 2018. Jede Fassung gilt für die Verträge aus ihrer Zeit (§ 191c Abs 3, 6, 8, 11). Außerhalb gibt es kein Ergebnis.

## Nicht modelliert

* Ob eine Belehrung im Einzelfall einen dieser Fehler hat: Eingabe.
* Prämie für vorläufige Deckung (§ 165a Abs 1 Satz 2), wie in `VersVG.Abschluss`.
* Verzugszinsen ab dem Rücktritt, Nutzen aus der Veranlagung über die gesetzlichen Zinsen hinaus und die Verjährung der Rückforderung selbst.
* Rechtsmissbrauch und Ansprüche gegen den Vermittler.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 165a VersVG in den Fassungen 1994 bis 2018, § 176 Abs 1a VersVG (Lebensversicherung: Rücktritt ohne Grund, falsche Belehrung, Rückzahlung der Prämien, Zinsen), OGH RS0130376, RS0132998, RS0133370, RS0133371, 7 Ob 10/20a, 7 Ob 83/26w | `versvg_leben_alt_belehrung`, `versvg_leben_alt_frist`, `versvg_leben_alt_ohne_belehrung`, `versvg_leben_alt_nachholen`, `versvg_leben_alt_ausnahmen`, `versvg_leben_alt_rueckzahlung`, `versvg_leben_alt_zinsen`

namespace AustrianLawLean.VersVG.RuecktrittLeben

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Praemienverzug (tageNach spaeter)

/-! ## Belehrung -/

/-- Wie der Versicherer über den Rücktritt belehrt hat. -/
inductive Belehrung where
  /-- Gar nicht. -/
  | keine
  /-- Richtig, auch wenn erst mit der Polizze. -/
  | richtig
  /-- Mit einer falschen Dauer der Frist. -/
  | falscheDauer
  /-- Antrag und Polizze nennen verschiedene Fristen, und niemand hat das richtiggestellt. -/
  | widerspruch
  /-- Nach fremdem Recht mit anderen Begriffen. -/
  | fremdesRecht
  /-- Beginn der Frist ungenau beschrieben. -/
  | beginnUngenau
  /-- Ohne Adresse des Versicherers. -/
  | ohneAdresse
  /-- Mit dem Wunsch, den Rücktritt schriftlich zu erklären. -/
  | schriftlichVerlangt
  deriving DecidableEq, Repr

/-- **OGH RS0130376, RS0132887, RS0132997, RS0133031, RS0133738, 7 Ob 83/26w:** Setzt diese Belehrung die Frist in Gang? -/
def genuegt : Belehrung → Bool
  | .richtig | .beginnUngenau | .ohneAdresse | .schriftlichVerlangt => true
  | .keine | .falscheDauer | .widerspruch | .fremdesRecht => false

/-! ## Frist -/

/-- Ein Vertrag und der Rücktritt davon. -/
structure Fall where
  /-- Tag, an dem der Vertrag zustande kam. -/
  vertrag : Datum
  /-- Tag, an dem der Kunde davon verständigt wurde, meist mit der Polizze. -/
  verstaendigt : Datum
  /-- Tag, an dem er die Anschrift des Versicherers kannte. `none`: noch nicht. -/
  anschrift : Option Datum
  /-- Tag, an dem er eine Belehrung hatte, die genügt (`genuegt`). `none`: noch nicht. -/
  belehrt : Option Datum
  /-- Er ist Verbraucher. -/
  verbraucher : Bool
  /-- Gruppenvertrag. -/
  gruppe : Bool
  /-- Laufzeit höchstens sechs Monate. -/
  kurz : Bool
  /-- Eine Niederlassung in Österreich hat den Vertrag geschlossen; zählt nur bis 1996. -/
  niederlassung : Bool
  /-- Tag, an dem er den Rücktritt abgeschickt hat. -/
  abgesendet : Datum
  /-- Tag, an dem der Rücktritt beim Versicherer ankam. -/
  zugegangen : Datum
  deriving DecidableEq, Repr

/-- **§ 165a Abs 1 in den Fassungen seit 1994:** Ab welchem Tag wie viele Tage? Die Belehrung kommt in `rechtzeitig` dazu. -/
def frist (f : Fall) : Datum × Nat :=
  if Datum.le ⟨2007, 1, 1⟩ f.vertrag then (f.verstaendigt, 30)
  else (f.vertrag, if Datum.le ⟨1997, 1, 1⟩ f.vertrag && Datum.lt f.vertrag ⟨2004, 10, 1⟩ then 14 else 30)

/-- Liegt der Rücktritt in der Frist, die am Tag nach `beginn` anfängt? -/
def innerhalb (f : Fall) (beginn : Datum) (k : Fristkalender) : Wertung :=
  let ende := tageNach beginn (frist f).2
  match inFrist k ende f.zugegangen, inFrist k ende f.abgesendet with
  | .ja, _ => .ja
  | _, .nein => .nein
  | _, _ => .offen

/-- **§ 165a Abs 2, 2a mit OGH RS0130376:** Ist der Rücktritt rechtzeitig? Fehlt die Anschrift, läuft die Frist nicht. Fehlt die Belehrung, läuft sie bei Verbrauchern mit Verträgen ab 1997 nicht; sonst ist es `offen`, wenn es darauf ankommt. Kam die Belehrung erst nach der Verständigung vom Vertrag, ist nach ihrer Frist nicht geklärt, ob der Rücktritt noch geht. -/
def rechtzeitig (f : Fall) (k : Fristkalender) : Wertung :=
  match f.anschrift with
  | none => .ja
  | some a =>
    let start := spaeter (frist f).1 a
    let ohne := innerhalb f start k
    let mit := f.belehrt.elim .ja fun b =>
      let r := innerhalb f (spaeter start b) k
      if Datum.lt f.verstaendigt b && r = .nein then .offen else r
    if (f.verbraucher && Datum.le ⟨1997, 1, 1⟩ f.vertrag) || mit = ohne then mit else .offen

/-- **§ 165a:** Ist der Rücktritt wirksam? Vertrag vor 1994 oder nach 2018: kein Ergebnis. -/
def wirksam (f : Fall) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt f.vertrag ⟨1994, 1, 1⟩ || Datum.lt ⟨2018, 12, 31⟩ f.vertrag then none
  else some (if f.gruppe || f.kurz || (f.niederlassung && Datum.lt f.vertrag ⟨1997, 1, 1⟩) then .nein else rechtzeitig f k)

/-! ## Was der Kunde zurückbekommt -/

/-- Posten, über die nach dem Rücktritt gestritten wird. -/
inductive Posten where
  /-- Versicherungssteuer. -/
  | versicherungssteuer
  /-- Teil der Prämie für den Schutz im Todesfall. -/
  | risikopraemie
  /-- Was der Versicherer schon ausgezahlt hat, etwa den Rückkaufswert. -/
  | schonAusgezahlt
  /-- Kosten des Abschlusses, auch die Provision. -/
  | abschlusskosten
  /-- Kosten der Verwaltung. -/
  | verwaltungskosten
  /-- Verlust des Fonds. -/
  | kursverlust
  deriving DecidableEq, Repr

/-- **OGH RS0133271, RS0133370, RS0133371:** Wird dieser Posten von den Prämien abgezogen? -/
def wirdAbgezogen : Posten → Bool
  | .versicherungssteuer | .risikopraemie | .schonAusgezahlt => true
  | .abschlusskosten | .verwaltungskosten | .kursverlust => false

/-- **§ 176 Abs 1a mit OGH 7 Ob 10/20a:** Rückzahlung nach einem wirksamen Rücktritt, ohne Zinsen. `praemien`: alles, was der Kunde gezahlt hat. -/
def rueckzahlung (praemien : Nat) (posten : List (Posten × Nat)) : Nat := praemien - ((posten.filter fun p => wirdAbgezogen p.1).map (·.2)).sum

/-- **§ 1480 ABGB mit OGH 7 Ob 10/20a:** Sind die Zinsen für diesen Tag verjährt? `klage`: Tag der Klage; `passte`: Der Vertrag entsprach beim Abschluss dem, was der Kunde brauchte; `abgehalten`: Die Verjährung hielt ihn vom Rücktritt ab. -/
def zinsenVerjaehrt (tag klage : Datum) (passte abgehalten : Wertung) (k : Fristkalender := argKalender) : Wertung :=
  (inFrist k (tag.plusJahre 3) klage).nicht.und (passte.nicht.und abgehalten).nicht

/-! ## Sätze -/

/-- Ein Vertrag vom Februar 2015 mit richtiger Belehrung in der Polizze. -/
def beispiel : Fall :=
  { vertrag := ⟨2015, 2, 2⟩, verstaendigt := ⟨2015, 2, 10⟩, anschrift := some ⟨2015, 2, 2⟩, belehrt := some ⟨2015, 2, 10⟩, verbraucher := true, gruppe := false,
    kurz := false, niederlassung := true, abgesendet := ⟨2015, 3, 9⟩, zugegangen := ⟨2015, 3, 10⟩ }

/-- **Welche Belehrung zählt:** die richtige, auch mit kleinen Fehlern. Nicht bei falscher Dauer, Widerspruch oder fremdem Recht. -/
theorem versvg_leben_alt_belehrung :
    genuegt .richtig = true ∧ genuegt .beginnUngenau = true ∧ genuegt .ohneAdresse = true ∧ genuegt .schriftlichVerlangt = true ∧
    genuegt .keine = false ∧ genuegt .falscheDauer = false ∧ genuegt .widerspruch = false ∧ genuegt .fremdesRecht = false := by decide

/-- **30 Tage ab der Nachricht vom Vertrag,** wenn alles richtig war. Polizze am Dienstag, 10. Februar 2015: bis 12. März. Bei Verträgen von 1997 bis September 2004 nur 14 Tage ab dem Abschluss. -/
theorem versvg_leben_alt_frist :
    wirksam beispiel = some .ja ∧ wirksam { beispiel with abgesendet := ⟨2015, 3, 12⟩, zugegangen := ⟨2015, 3, 12⟩ } = some .ja ∧
    wirksam { beispiel with abgesendet := ⟨2015, 3, 12⟩, zugegangen := ⟨2015, 3, 13⟩ } = some .offen ∧ wirksam { beispiel with abgesendet := ⟨2015, 3, 13⟩, zugegangen := ⟨2015, 3, 16⟩ } = some .nein ∧
    (let alt : Fall := { beispiel with vertrag := ⟨2004, 9, 28⟩, verstaendigt := ⟨2004, 10, 11⟩, anschrift := some ⟨2004, 9, 28⟩, belehrt := some ⟨2004, 9, 28⟩, abgesendet := ⟨2004, 10, 12⟩, zugegangen := ⟨2004, 10, 12⟩ }
     wirksam alt = some .ja ∧ wirksam { alt with abgesendet := ⟨2004, 10, 13⟩, zugegangen := ⟨2004, 10, 13⟩ } = some .nein ∧
     frist { alt with vertrag := ⟨2004, 9, 30⟩ } = (⟨2004, 9, 30⟩, 14) ∧ frist { alt with vertrag := ⟨2004, 10, 1⟩ } = (⟨2004, 10, 1⟩, 30) ∧ frist { alt with vertrag := ⟨2006, 12, 31⟩ } = (⟨2006, 12, 31⟩, 30) ∧
     frist { alt with vertrag := ⟨2007, 1, 1⟩ } = (⟨2004, 10, 11⟩, 30) ∧ frist { alt with vertrag := ⟨1997, 1, 1⟩ } = (⟨1997, 1, 1⟩, 14) ∧ frist { alt with vertrag := ⟨1996, 12, 31⟩ } = (⟨1996, 12, 31⟩, 30)) := by
  decide +kernel

/-- **Nie richtig belehrt:** Rücktritt noch nach elf oder zwanzig Jahren. Bei Unternehmern ist das offen. Fehlt die Anschrift des Versicherers, läuft die Frist für niemanden. -/
theorem versvg_leben_alt_ohne_belehrung :
    let f : Fall := { beispiel with belehrt := none, abgesendet := ⟨2026, 11, 3⟩, zugegangen := ⟨2026, 11, 4⟩ }
    wirksam f = some .ja ∧ wirksam { f with vertrag := ⟨2005, 3, 1⟩ } = some .ja ∧ wirksam { f with verbraucher := false } = some .offen ∧
    wirksam { f with verbraucher := false, abgesendet := ⟨2015, 3, 9⟩, zugegangen := ⟨2015, 3, 10⟩ } = some .ja ∧ wirksam { f with verbraucher := false, anschrift := none } = some .ja ∧
    wirksam { f with belehrt := some ⟨2015, 2, 10⟩ } = some .nein ∧ wirksam { f with belehrt := some ⟨2015, 2, 10⟩, anschrift := some ⟨2026, 10, 6⟩ } = some .ja := by decide +kernel

/-- **Belehrung nachgeholt** am Dienstag, 6. Oktober 2026: Bis 5. November ist der Rücktritt sicher möglich, danach ist es offen. -/
theorem versvg_leben_alt_nachholen :
    let f : Fall := { beispiel with belehrt := some ⟨2026, 10, 6⟩, abgesendet := ⟨2026, 11, 5⟩, zugegangen := ⟨2026, 11, 5⟩ }
    wirksam f = some .ja ∧ wirksam { f with abgesendet := ⟨2026, 11, 6⟩, zugegangen := ⟨2026, 11, 6⟩ } = some .offen ∧
    wirksam { f with belehrt := some ⟨2015, 2, 10⟩ } = some .nein ∧ wirksam { f with belehrt := some ⟨2015, 2, 11⟩ } = some .offen := by decide +kernel

/-- **Kein Rücktritt** bei Gruppenverträgen und bis sechs Monate Laufzeit. Bis 1996 gab es ihn nur bei Versicherern ohne Niederlassung in Österreich. -/
theorem versvg_leben_alt_ausnahmen :
    wirksam { beispiel with gruppe := true } = some .nein ∧ wirksam { beispiel with kurz := true } = some .nein ∧
    (let f : Fall := { beispiel with vertrag := ⟨1996, 12, 31⟩, belehrt := none }
     wirksam f = some .nein ∧ wirksam { f with niederlassung := false } = some .offen ∧ wirksam { f with vertrag := ⟨1997, 1, 1⟩ } = some .ja) ∧
    wirksam { beispiel with vertrag := ⟨1994, 1, 1⟩, niederlassung := false, anschrift := none } = some .ja ∧ wirksam { beispiel with vertrag := ⟨1993, 12, 31⟩ } = none ∧
    wirksam { beispiel with vertrag := ⟨2018, 12, 31⟩ } = some .ja ∧ wirksam { beispiel with vertrag := ⟨2019, 1, 1⟩ } = none := by decide +kernel

/-- **26.000 Euro gezahlt:** Davon gehen 1.000 Steuer, 100 Risikoprämie und 17.000 schon ausgezahlter Rückkaufswert weg. Es bleiben 7.900 Euro. Kosten und Kursverluste zählen nicht. -/
theorem versvg_leben_alt_rueckzahlung :
    rueckzahlung 2600000 [(.versicherungssteuer, 100000), (.risikopraemie, 10000), (.schonAusgezahlt, 1700000), (.abschlusskosten, 150000), (.verwaltungskosten, 80000), (.kursverlust, 500000)] = 790000 ∧
    rueckzahlung 2600000 [] = 2600000 := by decide

/-- **Zinsen:** Klage am 3. November 2026. Zinsen für einen Tag im Oktober 2023 sind verjährt, für den 3. November 2023 nicht. Die Ausnahme verlangt beides: Der Vertrag passte nicht, und die Verjährung hielt den Kunden vom Rücktritt ab. -/
theorem versvg_leben_alt_zinsen :
    let klage : Datum := ⟨2026, 11, 3⟩
    zinsenVerjaehrt ⟨2023, 10, 24⟩ klage .ja .nein = .ja ∧ zinsenVerjaehrt ⟨2023, 11, 3⟩ klage .ja .nein = .nein ∧ zinsenVerjaehrt ⟨2023, 10, 24⟩ klage .nein .ja = .nein ∧
    zinsenVerjaehrt ⟨2023, 10, 24⟩ klage .ja .ja = .ja ∧ zinsenVerjaehrt ⟨2023, 10, 24⟩ klage .nein .nein = .ja ∧ zinsenVerjaehrt ⟨2023, 10, 24⟩ klage .offen .ja = .offen := by decide +kernel

end AustrianLawLean.VersVG.RuecktrittLeben
