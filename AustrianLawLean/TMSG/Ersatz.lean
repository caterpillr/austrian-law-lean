import AustrianLawLean.TMSG.Bemessung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Tiroler Mindestsicherung: Rückerstattung, Kostenersatz, Verjährung und Hilfe Dritter (§§ 20, 22, 23, 25, 26 MSG Tir)

Fassung: RIS, Stand 24. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 20 `LTI40054554` (seit 1. Juli 2026), § 22 `LTI40030324`, § 23 `LTI40047019` (seit 1. Jänner 2022),
§ 25 `LTI40030327`, § 26 `LTI40030328` (§§ 22, 25, 26 seit 1. Jänner 2011).

Zitate (wörtlich, Auszüge):
* **§ 22 Abs 2 lit e:** „vor dem Erreichen der Volljährigkeit erbrachte Leistungen“
* **§ 23 Abs 3:** „die Kinder, Enkelkinder und Großeltern des (früheren) Mindestsicherungsbeziehers und“
* **§ 25 Abs 1:** „Nicht grundbücherlich sichergestellte Ersatzansprüche nach den §§ 22 und 23 verjähren drei Jahre nach dem
  Ablauf des Kalenderjahres, in dem die betreffenden Leistungen erbracht wurden.“
* **§ 26 Abs 2:** „Zu ersetzen sind nur jene Kosten nach Abs. 1, die innerhalb von sechs Monaten vor der Geltendmachung des
  Ersatzanspruches entstanden sind.“

## Geltungsbeginn

§§ 22, 25 und 26 gelten seit 1. Jänner 2011, § 23 seit 1. Jänner 2022, § 20 in dieser Fassung seit 1. Juli 2026 (davor
`LTI40039852`).

Zum Übergang siehe `TMSG.Bemessung`, Geltungsbeginn: Ob ein laufender Bezug neu zu bemessen ist, ist nicht geprüft.

## Rechtsprechung

Abgefragt am 24. 12. 2026 (RIS): `judikatur "MSG Tir §20"`, `§22`, `§23`, `§25`, `§26` beim `Vwgh` (3, 0, 1, 0, 1 Rechtssätze)
und beim `Lvwg` (56, 25, 5, 3, 5 Treffer, nicht durchgesehen).

* VwGH 29. 3. 2017, Ro 2016/10/0041: Die Verhaltensweisen der lit a bis c des § 20 Abs 1 müssen für die Gewährung kausal
  gewesen sein, und zurückzuerstatten ist nur, was zu Unrecht bezogen wurde (`rueckerstattung`).
* VwGH 29. 9. 2022, Ra 2021/10/0170: Die Rückerstattung nach § 20 Abs 1 trifft den Mindestsicherungsbezieher; jedes
  Mitglied der Bedarfsgemeinschaft hat seinen eigenen Anspruch (zur früheren Fassung).
* VwGH 23. 10. 2012, 2011/10/0201: § 23 Abs 3 lit a, wonach Kinder nicht zum Kostenersatz verpflichtet sind, hindert nicht,
  Unterhaltsleistungen eines Kindes bei der Bemessung der Leistung eines Elternteils zu berücksichtigen.
* VwGH 24. 6. 2015, 2012/10/0111: § 26 setzt voraus, dass die Hilfe so dringend war, dass das zuständige Organ nicht vorher
  benachrichtigt werden konnte (`helferErsatz`, Eingabe `dringend`).

## Befunde

* **Die Verjährung nach § 25 Abs 1 beginnt erst mit dem Jahresende (`verjaehrung_grenze`):** Eine Leistung vom 2. Jänner und
  eine vom 31. Dezember desselben Jahres verjähren am selben Tag (ausgewiesen: die Funktion nimmt nur das Jahr der Leistung).
* **Die Eltern haften nur für Leistungen vor der Volljährigkeit (`eltern_nur_minderjaehrige`), die Kinder, Enkel und Großeltern
  nie (`nachkommen_nie`).**

## Nicht modelliert

* Die Höhe der Raten, der Nachlass und die Grenze, dass der Erfolg der Mindestsicherung nicht gefährdet werden darf (§ 20 Abs 2,
  § 22 Abs 3 und 4), § 20 Abs 1 Satz 2 (Bemessung bei zugewiesener
  Wohnung) und der Unterhaltsmaßstab der §§ 94, 231 ABGB und § 12 EPG (§ 23 Abs 2).
* § 24 (Übergang der Ansprüche durch schriftliche Anzeige) und § 21 (Kostentragung zwischen Land und Gemeinden).
* Hemmung und Unterbrechung nach bürgerlichem Recht (§ 25 Abs 2): Die Funktion gibt dann `offen`.
* Ältere Fassungen: § 20 gilt in der modellierten Fassung seit 1. Juli 2026, § 23 seit 1. Jänner 2022, §§ 22, 25 und 26 seit
  1. Jänner 2011; davor sagen die Funktionen `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 22, 23, 25, 26 MSG Tir (Rückerstattung, Kostenersatz, Verjährung, Ersatz an Helfer) | `verjaehrung_grenze`, `eltern_nur_minderjaehrige`, `nachkommen_nie`

namespace AustrianLawLean.TMSG.Ersatz

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.TMSG.Bemessung (fassungGilt)

/-- § 20 Abs 1: die Umstände eines unrechtmäßigen Bezuges. -/
structure Bezug where
  /-- Lit a: unwahre Angaben über die Anspruchsvoraussetzungen haben die Gewährung herbeigeführt. -/
  unwahreAngaben : Bool
  /-- Lit b: Verschweigen entscheidungswesentlicher Tatsachen. -/
  verschwiegen : Bool
  /-- Lit c: Verletzung der Anzeigepflicht nach § 32. -/
  anzeigepflichtVerletzt : Bool
  /-- Grundleistungen trotz Ruhens oder Erlöschens gewährt. -/
  trotzRuhen : Bool
  /-- Ein Umstand nach lit a bis c war für die Gewährung kausal („herbeigeführt“). -/
  herbeigefuehrt : Bool
  /-- Die Leistung wurde zu Unrecht bezogen. -/
  zuUnrecht : Bool

/-- § 20 Abs 1: Sind die Leistungen zurückzuerstatten? Nur, was zu Unrecht bezogen wurde: bei Ruhen oder Erlöschen ohne
    Verschulden, bei lit a bis c nur, wenn der Umstand die Gewährung herbeigeführt hat (VwGH Ro 2016/10/0041). -/
def rueckerstattung (stichtag : Datum) (b : Bezug) : Option Bool :=
  if !fassungGilt stichtag then none
  else some (b.zuUnrecht && (b.trotzRuhen ||
    (b.herbeigefuehrt && (b.unwahreAngaben || b.verschwiegen || b.anzeigepflichtVerletzt))))

/-- § 22 Abs 1 lit a bis d: die Gründe für den Kostenersatz durch den Bezieher. -/
structure Ersatzgrund where
  /-- Lit a: nach dem Bezug zu Vermögen gelangt, das nicht aus eigener Erwerbstätigkeit stammt. -/
  neuesVermoegen : Bool
  /-- Lit b: nachträglich bekannt, dass zur Zeit der Gewährung Vermögen vorhanden war. -/
  damaligesVermoegen : Bool
  /-- Lit c: Verpflichtung zum Ersatz nach § 15 Abs 7. -/
  verpflichtungLiegenschaft : Bool
  /-- Lit d: vorläufige Leistung (§ 31 Abs 2) nicht oder nur geringer zuerkannt. -/
  vorlaeufigNichtZuerkannt : Bool

/-- § 22 Abs 2 lit a bis e: Leistungen, die nie zu ersetzen sind. -/
inductive Leistungsart where
  /-- Lit a: Schutz bei ansteckender Krankheit (Epidemiegesetz). -/
  | ansteckendeKrankheit
  /-- Lit b: Schutz bei Schwangerschaft und Entbindung. -/
  | schwangerschaftEntbindung
  /-- Lit c: Hilfe zur Erziehung und Erwerbsbefähigung. -/
  | erziehungUndErwerbsbefaehigung
  /-- Lit d: Hilfe zur Arbeit. -/
  | hilfeZurArbeit
  /-- Jede andere Leistung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Beginn der Stammfassung der §§ 22, 25 und 26 (1. Jänner 2011). -/
def stammfassung : Datum := ⟨2011, 1, 1⟩

/-- § 22 Abs 1 und 2: Ist der Bezieher zum Ersatz der Kosten dieser Leistung verpflichtet? Ein Grund nach Abs 1 und keine
    Ausnahme nach Abs 2; lit e: vor der Volljährigkeit erbrachte Leistungen nicht. Nur die Pflicht dem Grunde nach: Nach Abs 3
    darf ihre Erfüllung den Erfolg der Mindestsicherung nicht gefährden. -/
def ersatzpflicht (stichtag : Datum) (g : Ersatzgrund) (art : Leistungsart) (vorVolljaehrigkeit : Bool) : Option Bool :=
  if !Datum.le stammfassung stichtag then none
  else some ((g.neuesVermoegen || g.damaligesVermoegen || g.verpflichtungLiegenschaft || g.vorlaeufigNichtZuerkannt)
    && art == .sonstige && !vorVolljaehrigkeit)

/-- § 23 Abs 3: die Verwandtschaft des Dritten zum Bezieher. -/
inductive Verwandtschaft where
  | kind
  | enkel
  | grosselternteil
  | elternteil
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 3: Kostenersatz durch Dritte, die der Bezieher im Bezugszeitraum in Anspruch nehmen konnte. -/
def dritteErsatzpflicht (stichtag : Datum) (anspruchImBezug : Bool) (v : Verwandtschaft) (nachVolljaehrigkeit : Bool) :
    Option Bool :=
  if !Datum.le ⟨2022, 1, 1⟩ stichtag then none
  else some (anspruchImBezug &&
    match v with
    | .kind | .enkel | .grosselternteil => false
    | .elternteil => !nachVolljaehrigkeit
    | .sonstige => true)

/-- § 25 Abs 1: der letzte Tag der Verjährungsfrist für eine im Jahr `jahr` erbrachte Leistung. -/
def verjaehrtBis (jahr : Nat) : Datum := ⟨jahr + 3, 12, 31⟩

/-- § 25 Abs 1 und 2: Ist der Ersatzanspruch am Tag `tag` verjährt? Bis zum 31. Dezember des dritten Folgejahres nein. Fällt
    dieser Tag auf einen freien Tag, ist bis zum nächsten Werktag `offen` (§ 903 ABGB ist nicht angeordnet, Lesart offen).
    Für grundbücherlich sichergestellte Ansprüche sagt § 25 nichts (`offen`), bei Hemmung oder Unterbrechung nach Abs 2 ist
    das Ergebnis `offen`. Für Leistungen vor 2011 (§ 25 gilt seit 1. Jänner 2011) und für einen Tag vor dem Leistungsjahr `none`. -/
def verjaehrt (grundbuecherlich hemmungOderUnterbrechung : Bool) (leistungsjahr : Nat) (tag : Datum) :
    Option Wertung :=
  if leistungsjahr < 2011 || tag.jahr < leistungsjahr then none
  else if grundbuecherlich then some offen
  else
    let letzter := (verjaehrtBis leistungsjahr).toTag
    let ende := Fristende.Ende.aus letzter
      ((Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) letzter).spaet)
    some (match ende.rechtzeitig tag.toTag with
      | .ja => nein
      | .nein => if hemmungOderUnterbrechung then offen else ja
      | .offen => offen)

/-- § 26 Abs 2: Fallen Kosten vom Tag `kosten` innerhalb der sechs Monate vor der Geltendmachung am Tag `antrag`? Der Text
    sagt weder, ob rückwärts vom Antrag oder vorwärts von den Kosten gezählt wird, noch, was an einem freien Tag gilt. `ja`,
    wenn beide Zählungen ohne Verschiebung es bejahen; `nein`, wenn die Kosten nach dem Antrag liegen oder beide es auch mit
    der Verschiebung des vorwärts gerechneten Endes auf den nächsten Werktag verneinen; sonst `offen` (Lesarten). -/
def inSechsMonaten (stichtag : Datum) (kosten antrag : Datum) : Option Wertung :=
  if !Datum.le stammfassung stichtag then none
  else if !Datum.le kosten antrag then some nein
  else
    let rueck := Datum.le (DatumZurueck.monateZurueck antrag 6) kosten
    let letzter := (Datum.plusMonate kosten 6).toTag
    let ende := (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) letzter).spaet
    some (if rueck && decide (antrag.toTag ≤ letzter) then ja
      else if !rueck && decide (ende < antrag.toTag) then nein
      else offen)

/-- § 26 Abs 1 und 3: Ersatz nur, wenn die Hilfe so dringend war, dass das Organ nicht vorher benachrichtigt werden konnte;
    dann die tatsächlichen Kosten in Cent, höchstens der Vergleichsbetrag `grenze`: bei Ärzten und privaten
    Krankenanstalten die Kassenkosten, bei öffentlichen die Gebühren, sonst (Lesart ‚Im Übrigen‘) was bei vorheriger
    Gewährung angefallen wäre. Die sechs Monate des § 26 Abs 2 prüft diese Funktion nicht, sondern `inSechsMonaten`. -/
def helferErsatz (stichtag : Datum) (dringend : Bool) (kosten grenze : Nat) : Option Nat :=
  if !Datum.le stammfassung stichtag then none else some (if dringend then min kosten grenze else 0)

/-- § 20 Abs 1: Bei Ruhen genügt der unrechtmäßige Bezug, sonst braucht es einen kausalen Umstand. -/
theorem rueckerstattung_beispiel :
    rueckerstattung ⟨2027, 1, 1⟩ ⟨false, false, false, false, true, true⟩ = some false ∧
    rueckerstattung ⟨2027, 1, 1⟩ ⟨false, false, false, true, false, true⟩ = some true ∧
    rueckerstattung ⟨2027, 1, 1⟩ ⟨true, false, false, false, true, true⟩ = some true ∧
    rueckerstattung ⟨2027, 1, 1⟩ ⟨true, false, false, false, false, true⟩ = some false ∧
    rueckerstattung ⟨2027, 1, 1⟩ ⟨true, false, false, false, true, false⟩ = some false ∧
    rueckerstattung ⟨2026, 6, 30⟩ ⟨true, false, false, false, true, true⟩ = none := by
  decide

/-- § 22 Abs 1 und 2: Ohne Grund kein Ersatz; die Ausnahmen wirken gegen jeden Grund. -/
theorem ersatz_beispiel :
    ersatzpflicht ⟨2027, 1, 1⟩ ⟨true, false, false, false⟩ .sonstige false = some true ∧
    ersatzpflicht ⟨2027, 1, 1⟩ ⟨false, false, false, false⟩ .sonstige false = some false ∧
    ersatzpflicht ⟨2027, 1, 1⟩ ⟨true, true, true, true⟩ .hilfeZurArbeit false = some false ∧
    ersatzpflicht ⟨2027, 1, 1⟩ ⟨true, true, true, true⟩ .ansteckendeKrankheit false = some false ∧
    ersatzpflicht ⟨2027, 1, 1⟩ ⟨true, false, false, false⟩ .sonstige true = some false ∧
    ersatzpflicht ⟨2010, 12, 31⟩ ⟨true, false, false, false⟩ .sonstige false = none := by
  decide

/-- § 23 Abs 3 lit a: Kinder, Enkel und Großeltern haften nie. -/
theorem nachkommen_nie (s : Datum) (hs : Datum.le ⟨2022, 1, 1⟩ s = true) (a n : Bool) :
    dritteErsatzpflicht s a .kind n = some false ∧ dritteErsatzpflicht s a .enkel n = some false ∧
    dritteErsatzpflicht s a .grosselternteil n = some false := by
  simp [dritteErsatzpflicht, hs]

/-- § 23 Abs 1 und 3 lit b: Eltern haften für Leistungen vor der Volljährigkeit, nicht danach; andere Dritte nur mit Anspruch
    im Bezugszeitraum. -/
theorem eltern_nur_minderjaehrige :
    dritteErsatzpflicht ⟨2027, 1, 1⟩ true .elternteil false = some true ∧
    dritteErsatzpflicht ⟨2027, 1, 1⟩ true .elternteil true = some false ∧
    dritteErsatzpflicht ⟨2027, 1, 1⟩ true .sonstige true = some true ∧
    dritteErsatzpflicht ⟨2027, 1, 1⟩ false .sonstige true = some false := by
  decide

/-- § 25 Abs 1: Die Frist hängt nur am Kalenderjahr der Leistung (Eingabe) und endet am 31. Dezember des dritten Folgejahres. -/
theorem verjaehrung_grenze :
    verjaehrt false false 2027 ⟨2030, 12, 31⟩ = some nein ∧
    verjaehrt false false 2027 ⟨2031, 1, 1⟩ = some ja ∧
    verjaehrt false false 2028 ⟨2031, 12, 31⟩ = some nein ∧
    verjaehrt true false 2027 ⟨2040, 1, 1⟩ = some offen ∧
    verjaehrt false true 2027 ⟨2040, 1, 1⟩ = some offen ∧
    verjaehrt false false 2010 ⟨2014, 1, 1⟩ = none ∧
    verjaehrt false false 2027 ⟨1999, 1, 1⟩ = none := by
  decide +kernel

/-- § 25 Abs 1: Endet die Frist an einem Sonntag (31. Dezember 2028), so ist der nächste Werktag `offen`. -/
theorem verjaehrung_sonntag :
    verjaehrt false false 2025 ⟨2028, 12, 31⟩ = some nein ∧
    verjaehrt false false 2025 ⟨2029, 1, 2⟩ = some offen ∧
    verjaehrt false false 2025 ⟨2029, 1, 3⟩ = some ja := by
  decide +kernel

/-- § 26 Abs 2: die Grenze sechs Monate vor dem Antrag. -/
theorem sechs_monate_grenze :
    inSechsMonaten ⟨2027, 1, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some ja ∧
    inSechsMonaten ⟨2027, 1, 1⟩ ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = some offen ∧
    inSechsMonaten ⟨2027, 1, 1⟩ ⟨2026, 8, 1⟩ ⟨2027, 3, 1⟩ = some nein ∧
    inSechsMonaten ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 8, 31⟩ = some offen ∧
    inSechsMonaten ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = some nein := by
  decide +kernel

/-- § 26 Abs 3: Der Ersatz ist nie höher als die Kosten und nie höher als die Grenze. -/
theorem helfer_grenzen (s : Datum) (d : Bool) (k g e : Nat) (h : helferErsatz s d k g = some e) : e ≤ k ∧ e ≤ g := by
  unfold helferErsatz at h
  split at h
  · contradiction
  · simp only [Option.some.injEq] at h
    split at h <;> omega

/-- § 26 Abs 3: Beispiel. -/
theorem helfer_beispiel :
    helferErsatz ⟨2027, 1, 1⟩ true 5000 3000 = some 3000 ∧ helferErsatz ⟨2027, 1, 1⟩ true 2000 3000 = some 2000 ∧
    helferErsatz ⟨2027, 1, 1⟩ false 5000 3000 = some 0 ∧ helferErsatz ⟨2010, 12, 31⟩ true 5000 3000 = none := by
  decide

end AustrianLawLean.TMSG.Ersatz
