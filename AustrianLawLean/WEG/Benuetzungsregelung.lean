import AustrianLawLean.Grundlagen.Wertung

/-!
# Benützungsregelung (§ 17 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 17 (`NOR40029901`).

Zitate:
* **§ 17 WEG 2002:**
  * § 17 Abs 1: „Sämtliche Wohnungseigentümer können schriftlich eine Vereinbarung über die Benützung der verfügbaren allgemeinen Teile der Liegenschaft treffen.“
  * § 17 Abs 2 Satz 1: „Jeder Wohnungseigentümer kann eine gerichtliche Regelung über die Benützung der verfügbaren allgemeinen Teile der Liegenschaft oder die gerichtliche Abänderung einer bestehenden Regelung aus wichtigen Gründen beantragen.“
  * § 17 Abs 2 Satz 2: „Im erstgenannten Fall kann während des Verfahrens über den Antrag mit einer Mehrheit von zwei Dritteln der Anteile eine vorläufige Benützungsregelung beschlossen werden.“
  * § 17 Abs 3 Satz 1: „Die Benützungsregelung wird durch den Wechsel eines Wohnungseigentümers nicht berührt.“
  * § 17 Abs 3 Satz 2: „Sie ist bei Festsetzung durch das Gericht von Amts wegen, sonst, sofern die Unterschrift auch nur eines Wohnungseigentümers öffentlich beglaubigt ist, auf Antrag dieses oder eines anderen Wohnungseigentümers im Grundbuch ersichtlich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 17 (19). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* RS0117862 (§ 17 Abs 1): »Einer Vereinbarung nach § 17 Abs 1 WEG (Benützungsregelung) können jene allgemeinen Teile der Liegenschaft unterzogen werden, die nicht zwingend allgemeine Teile zu bleiben haben und insofern verfügbar sind.«
* RS0118535 (§ 17 Abs 1): »Eine Benützungsvereinbarung kann auch für den künftigen Fall der Verfügbarkeit eines Objektes geschlossen werden.«
* RS0118456 (§ 17 Abs 2): »ist nach dem im Zeitpunkt des Abschlusses der Vereinbarung geltenden Recht zu beurteilen.« (Eingabe ‚bestehende Regelung‘; nur auf die Vereinbarung bezogen).
* RS0118532 (§ 17 Abs 3): »Die Ersichtlichmachung einer schriftlichen Benützungsvereinbarung im Grundbuch wirkt nur deklarativ.« Die Wirksamkeit (`Benuetzungsregelung.vereinbarungWirksam`) hängt darum nicht an der Eintragung.

Nicht übernommen:
* RS0117165 (Auslegung bei gesetzlichem Schriftformgebot): Auslegungsregel ohne Rechengröße.
* RS0013612 (Nutzung nach Anteil bei persönlichem Bedarf, altes Miteigentumsrecht): Wertung der Verteilung, nicht in § 17.
* RS0013619 (Übernahme eines Anteils als Eintritt in die Vereinbarung ‚in der Regel‘): Auslegungsvermutung; § 17 Abs 3 Satz 1 ordnet den Bestand schon an.
* RS0105691 (Verfügbarkeit unabhängig vom Gebäudebegriff, § 15 WEG 1975 und Vorarlberger Baurecht): alte Fassung.
* RS0101498 (gerichtliche Regelung als Ermessensentscheidung nach Interessenabwägung): Inhalt der Regelung, nicht Voraussetzung des Antrags.
* RWZ0000214 (LG, Grundbuchsprüfung nur formal): betrifft ein Gericht zweiter Instanz; `Benuetzungsregelung.ersichtlichmachung` prüft ohnehin nur die Form.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 17 Abs 2 Satz 1: ob die Abänderung auch eine bloß tatsächliche Regelung betrifft, ist nicht gesagt; das Modell verlangt eine bestehende
  Regelung durch Vereinbarung oder Gericht. Ob neben einer gerichtlichen Regelung eine neue beantragt werden kann, sagt der Satz nicht.
* § 17 Abs 2 Satz 1: ob der gerichtliche Antrag auch ein erst künftig verfügbares Objekt erfassen kann (RS0118535 betrifft die Vereinbarung), ist
  offen.
* § 17 Abs 2 Satz 2: Die vorläufige Regelung nennt nur ‚den erstgenannten Fall‘.

## Befunde

* **Alle und schriftlich (`Benuetzungsregelung.vereinbarung_beispiele`):** Die Vereinbarung braucht sämtliche Wohnungseigentümer und Schriftform.
* **Zwei Drittel der Anteile (`Benuetzungsregelung.vorlaeufig_beispiele`):** Die vorläufige Regelung ist nur im Verfahren über eine neue Regelung möglich.
* **Wechsel berührt nichts (`benuetzer_wechsel`):** Der jeweilige Eigentümer des zugewiesenen Objekts benützt.

**Annahmen:** ‚Zwei Drittel der Anteile‘ sind zwei Drittel aller Miteigentumsanteile.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 42 Mutanten, 37 gültig, 37 getötet, 0 überlebt, 5 ungültig. Ohne brechenden Mutanten: `benuetzer_wechsel`; die Definition des Benützers hat keinen gültigen Werkzeug-Mutanten, ein von Hand gesetzter Mutant bricht.

## Nicht modelliert

* Inhalt und Billigkeit der gerichtlichen Regelung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 WEG 2002, OGH RS0117862, RS0118535, RS0118456, RS0118532 | `Benuetzungsregelung.vereinbarung_beispiele`, `regelungsantrag_beispiele`, `Benuetzungsregelung.vorlaeufig_beispiele`, `benuetzer_wechsel`, `ersichtlichmachung_beispiele`

namespace AustrianLawLean.WEG.Benuetzungsregelung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Worüber die Regelung getroffen wird. -/
inductive Gegenstand17 where
  /-- Ein allgemeiner Teil, der nicht zwingend allgemein bleiben muss (RS0117862). -/
  | verfuegbarerAllgemeinerTeil
  /-- Ein derzeit nicht verfügbares Objekt für den künftigen Fall der Verfügbarkeit (RS0118535). -/
  | kuenftigVerfuegbar
  /-- Ein zwingend allgemeiner Teil. -/
  | zwingendAllgemein
  /-- Rechte an einer Nachbarliegenschaft (RS0117862: kein allgemeiner Teil). -/
  | rechtAnNachbarliegenschaft
  deriving DecidableEq, Repr

/-- Ob der Gegenstand eine Benützungsregelung zulässt. -/
def Gegenstand17.regelbar : Gegenstand17 → Bool
  | .verfuegbarerAllgemeinerTeil | .kuenftigVerfuegbar => true
  | .zwingendAllgemein | .rechtAnNachbarliegenschaft => false

/-- § 17 Abs 1: Sämtliche Wohnungseigentümer können schriftlich eine Vereinbarung über verfügbare allgemeine Teile treffen: Fehlt die Zustimmung
    aller oder die Schriftform, ist es keine Vereinbarung nach Abs 1.

    @key p17/abs1 -/
def vereinbarungWirksam (alle schriftlich : Bool) (g : Gegenstand17) : Bool :=
  alle && schriftlich && g.regelbar

/-- Alle, schriftlich, verfügbar: wirksam, auch für den künftigen Fall; sonst nicht. -/
theorem vereinbarung_beispiele :
    vereinbarungWirksam true true .verfuegbarerAllgemeinerTeil = true ∧ vereinbarungWirksam true true .kuenftigVerfuegbar = true ∧
    vereinbarungWirksam false true .verfuegbarerAllgemeinerTeil = false ∧ vereinbarungWirksam true false .verfuegbarerAllgemeinerTeil = false ∧
    vereinbarungWirksam true true .zwingendAllgemein = false ∧ vereinbarungWirksam true true .rechtAnNachbarliegenschaft = false := by
  decide

/-- Wer eine Regelung festgesetzt hat. -/
inductive Festsetzer where
  | gericht
  | vereinbarung
  deriving DecidableEq, Repr

/-- Was der Antrag an das Gericht will. -/
inductive Antragsart17 where
  /-- Eine neue gerichtliche Regelung. -/
  | neueRegelung
  /-- Die gerichtliche Abänderung einer bestehenden Regelung. -/
  | abaenderung
  deriving DecidableEq, Repr

/-- Antwort auf den Antrag. -/
inductive Antrag17 where
  | zulaessig
  | unzulaessig
  /-- Die wichtigen Gründe stehen nicht fest, oder der Antrag betrifft ein erst künftig verfügbares Objekt. -/
  | offen
  /-- § 17 Abs 2 Satz 1 sagt zu diesem Fall nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Lage beim Antrag. -/
structure Regelungsantrag where
  art : Antragsart17
  /-- Der Antragsteller ist Wohnungseigentümer. -/
  wohnungseigentuemer : Bool
  gegenstand : Gegenstand17
  /-- Es besteht schon eine Regelung, nach ihrer Herkunft; eine Vereinbarung zählt nur, wenn sie nach dem Recht ihres Abschlusses wirksam ist
      (RS0118456). `none`: keine. -/
  bestehendeRegelung : Option Festsetzer
  /-- Wichtige Gründe für die Abänderung (unbestimmter Rechtsbegriff). -/
  wichtigeGruende : Wertung

/-- § 17 Abs 2 Satz 1: Jeder Wohnungseigentümer kann eine Regelung über verfügbare allgemeine Teile oder die Abänderung einer bestehenden aus
    wichtigen Gründen beantragen. Eine nach damaligem Recht wirksame Vereinbarung nimmt dem Gegenstand die Verfügbarkeit (RS0118456); dann bleibt
    nur die Abänderung. Zu einer neuen Regelung neben einer gerichtlichen sagt der Satz nichts. Ob der gerichtliche Antrag ein erst künftig
    verfügbares Objekt erfasst, ist offen (der Satz spricht von verfügbaren Teilen; RS0118535 betrifft die Vereinbarung).

    @key p17/abs2/satz1 -/
def pruefeRegelungsantrag (a : Regelungsantrag) : Antrag17 :=
  if !a.wohnungseigentuemer then .nichtGeregelt
  else if !a.gegenstand.regelbar then .unzulaessig
  else
    let kuenftig := a.gegenstand = .kuenftigVerfuegbar
    match a.art with
    | .neueRegelung =>
      match a.bestehendeRegelung with
      | some .vereinbarung => .unzulaessig
      | some .gericht => .nichtGeregelt
      | none => if kuenftig then .offen else .zulaessig
    | .abaenderung =>
      if a.bestehendeRegelung = none then .nichtGeregelt
      else match a.wichtigeGruende with
        | .ja => if kuenftig then .offen else .zulaessig
        | .nein => .unzulaessig
        | .offen => .offen

/-- Musterantrag auf neue Regelung. -/
def musterAntrag : Regelungsantrag :=
  { art := .neueRegelung, wohnungseigentuemer := true, gegenstand := .verfuegbarerAllgemeinerTeil,
    bestehendeRegelung := none, wichtigeGruende := .offen }

/-- Neue Regelung: zulässig ohne bestehende, neben einer Vereinbarung unzulässig, neben einer gerichtlichen nicht geregelt; Abänderung der einen
    wie der anderen nur bei wichtigen Gründen; ein erst künftig verfügbares Objekt bleibt offen; ein Nichteigentümer ist nicht genannt. -/
theorem regelungsantrag_beispiele :
    pruefeRegelungsantrag musterAntrag = .zulaessig ∧
    pruefeRegelungsantrag { musterAntrag with bestehendeRegelung := some .vereinbarung } = .unzulaessig ∧
    pruefeRegelungsantrag { musterAntrag with bestehendeRegelung := some .gericht } = .nichtGeregelt ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung } = .nichtGeregelt ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung, bestehendeRegelung := some .vereinbarung } = .offen ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung, bestehendeRegelung := some .vereinbarung, wichtigeGruende := .ja } = .zulaessig ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung, bestehendeRegelung := some .gericht, wichtigeGruende := .ja } = .zulaessig ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung, bestehendeRegelung := some .gericht, wichtigeGruende := .nein } = .unzulaessig ∧
    pruefeRegelungsantrag { musterAntrag with gegenstand := .kuenftigVerfuegbar } = .offen ∧
    pruefeRegelungsantrag { musterAntrag with gegenstand := .kuenftigVerfuegbar, bestehendeRegelung := some .vereinbarung } = .unzulaessig ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung, gegenstand := .kuenftigVerfuegbar, bestehendeRegelung := some .vereinbarung, wichtigeGruende := .ja } = .offen ∧
    pruefeRegelungsantrag { musterAntrag with art := .abaenderung, gegenstand := .kuenftigVerfuegbar, bestehendeRegelung := some .vereinbarung, wichtigeGruende := .nein } = .unzulaessig ∧
    pruefeRegelungsantrag { musterAntrag with wohnungseigentuemer := false } = .nichtGeregelt ∧
    pruefeRegelungsantrag { musterAntrag with gegenstand := .zwingendAllgemein } = .unzulaessig := by decide

/-- § 17 Abs 2 Satz 2: Während des Verfahrens über eine neue Regelung kann eine vorläufige mit zwei Dritteln der Anteile beschlossen werden:
    `.ja` bei Mehrheit, `.nein` ohne („mit einer Mehrheit“), `.offen`, wo der Satz nichts sagt (Abänderung, kein anhängiges Verfahren).

    @key p17/abs2/satz2 -/
def vorlaeufigeRegelung (art : Antragsart17) (anhaengig : Bool) (dafuer gesamt : Nat) : Wertung :=
  if art = .neueRegelung && anhaengig then
    (if 2 * gesamt ≤ 3 * dafuer then .ja else .nein)
  else .offen

/-- Zwei Drittel der Anteile genügen, darunter nicht; außerhalb des erstgenannten Falls sagt der Satz nichts. -/
theorem vorlaeufig_beispiele :
    vorlaeufigeRegelung .neueRegelung true 2 3 = .ja ∧ vorlaeufigeRegelung .neueRegelung true 66 100 = .nein ∧
    vorlaeufigeRegelung .neueRegelung true 67 100 = .ja ∧ vorlaeufigeRegelung .abaenderung true 3 3 = .offen ∧
    vorlaeufigeRegelung .neueRegelung false 3 3 = .offen := by decide

/-- § 17 Abs 3 Satz 1: Wer eine Fläche benützen darf: der jeweilige Eigentümer des Objekts, dem die Regelung sie zuweist. Ein Wechsel des
    Eigentümers ändert nicht die Zuweisung.

    @key p17/abs3/satz1 -/
def benuetzer (zuweisung : Nat → Option Nat) (eigentuemer : Nat → Nat) (flaeche : Nat) : Option Nat :=
  (zuweisung flaeche).map eigentuemer

/-- Fläche 1 gehört zu Objekt 7: Vor dem Verkauf benützt sie Person 3, danach Person 4; eine nicht zugewiesene Fläche hat keinen. -/
theorem benuetzer_wechsel :
    benuetzer (fun f => if f = 1 then some 7 else none) (fun _ => 3) 1 = some 3 ∧
    benuetzer (fun f => if f = 1 then some 7 else none) (fun _ => 4) 1 = some 4 ∧
    benuetzer (fun f => if f = 1 then some 7 else none) (fun _ => 4) 2 = none := by decide

/-- Wie die Regelung ins Grundbuch kommt. -/
inductive Ersichtlichmachung where
  | vonAmtsWegen
  | aufAntrag
  | keine
  deriving DecidableEq, Repr

/-- § 17 Abs 3 Satz 2: Bei Festsetzung durch das Gericht von Amts wegen, sonst auf Antrag, sofern die Unterschrift auch nur eines Wohnungseigentümers
    öffentlich beglaubigt ist (RS0118532: die Ersichtlichmachung wirkt nur deklarativ).

    @key p17/abs3/satz2 -/
def ersichtlichmachung (f : Festsetzer) (beglaubigteUnterschrift : Bool) : Ersichtlichmachung :=
  match f with
  | .gericht => .vonAmtsWegen
  | .vereinbarung => if beglaubigteUnterschrift then .aufAntrag else .keine

/-- Gericht: immer von Amts wegen; Vereinbarung nur mit Beglaubigung. -/
theorem ersichtlichmachung_beispiele :
    ersichtlichmachung .gericht false = .vonAmtsWegen ∧ ersichtlichmachung .gericht true = .vonAmtsWegen ∧
    ersichtlichmachung .vereinbarung true = .aufAntrag ∧ ersichtlichmachung .vereinbarung false = .keine := by decide

end AustrianLawLean.WEG.Benuetzungsregelung
