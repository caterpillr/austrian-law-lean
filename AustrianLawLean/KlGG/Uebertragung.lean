import AustrianLawLean.KlGG.Kuendigung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kleingartengesetz: Vertragsparteien, Übertragung und Eintritt (§§ 4, 14, 15 Abs 1a und 4, 20 Abs 3)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, CC BY 4.0.
Keine Rechtsauskunft. Siehe README.

**§ 4 KlGG** (NOR12146549): „Pachtverträge über Grundstücke (Grundstücksteile) zum Zwecke ihrer Weiterverpachtung als Kleingärten
(Generalpachtverträge) dürfen bei sonstiger Nichtigkeit nur mit Gebietskörperschaften, mit Kleingärtnervereinen, mit
Verbänden der Kleingärtnervereine oder mit Unternehmern, sofern sie die Grundstücke (Grundstücksteile) an ihre
Betriebsangehörigen in Unterpacht weitergeben, abgeschlossen werden.“

**§ 14 KlGG** (NOR12159416): Abs 1: „Die Übertragung der Rechte aus einem Unterpachtvertrag an einem Kleingarten auf eine andere
Person bedarf zu ihrer Wirksamkeit der schriftlichen Zustimmung des Generalpächters.“ Abs 2: „Weigert sich der
Generalpächter ohne wichtigen Grund, der Übertragung des Kleingartens an den Ehegatten, an den Lebensgefährten
(§ 14 Abs. 3 zweiter Satz MRG), an einen Verwandten in gerader Linie oder an ein Wahlkind des Unterpächters zuzustimmen,
so kann das Gericht auf Antrag des Kleingärtners die Zustimmung des Generalpächters ersetzen.“ Abs 3: „Die Bestimmungen des
Abs. 2 finden auf Eisenbahngrundstücke keine Anwendung.“

**§ 15 Abs 1a und 4 KlGG** (NOR12159417): Abs 1a: „Wenn Ehegatten oder Lebensgefährten gemeinsam Unterpächter sind und einer
von ihnen stirbt, setzt der andere den Unterpachtvertrag allein fort; wenn auch er stirbt, gilt Abs. 1.“ Abs 4: „Das
Eintrittsrecht nach Abs. 1 ist bei Eisenbahngrundstücken auf Personen beschränkt, die selbst Bedienstete des in Betracht
kommenden Eisenbahnunternehmens sind oder von ihm einen Versorgungsgenuß beziehen; in diesem Fall erlischt der
Unterpachtvertrag mit Ende des Jahres, in dem der Versorgungsgenuß endet.“

**§ 20 Abs 3 KlGG** (NOR12146565): „Bestehende Generalpachtverträge über kleingärtnerisch genutzte Grundstücke
(Grundstücksteile) mit anderen als den im § 4 genannten Vertragsparteien bleiben aufrecht.“

## Geltungsbeginn

§§ 4 und 20 gelten seit 10. Jänner 1959 (§ 20 in der heutigen Gliederung seit 22. März 1990; vorher standen die Regeln als
Abs 2 bis 4). §§ 14 und 15 wurden mit 1. September 1999 geändert (BGBl. I Nr. 147/1999, Art. VI Z 4 und 5, Art. IX Z 3):
Bis 22. März 1990 stand die Regel des § 20 Abs 3 als Abs 4 dort, mit einem
Eintrittsrecht der Kleingärtnervereine auf Antrag (nicht modelliert). Vorher nannte § 14 Abs 2 die Lebensgefährten nicht und § 15 hatte keinen Abs 1a. Nach Art. IX Z 11 gelten die Änderungen
ab ihrem Inkrafttreten auch für früher geschlossene Verträge. `ersetzungMoeglich` und `nachTod` haben deshalb einen Stichtag.

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG §14‘, 4 Treffer, 24. 12. 2026), Wortlaut gelesen:

* **RS0112783** (6 Ob 246/99s): Bei Ehewohnungen auf Kleingartenparzellen kann das Aufteilungsgericht anordnen, dass ein
  Ehegatte anstelle des anderen eintritt, »ohne dass es einer Zustimmung des Generalpächters nach § 14 Abs 1 KlGG bedürfte«.
* **RS0112784** (6 Ob 246/99s, 1 Ob 167/12h): »Die Übertragung der Unterpachtrechte durch Verfügungen im Rahmen eines
  nachehelichen Aufteilungsverfahrens nach § 87 Abs 2 EheG bedarf nicht der Zustimmung des Generalpächters.«
* **RS0063778** (6 Ob 777/79, zu § 14 Abs 2): »Nur der Unterpächter ist antragsberechtigt.« Der Antrag ist im Modell
  vorausgesetzt.
* **RS0099318** (7 Ob 698/80, zu §§ 14 und 15): Verhältnis von Übertragung unter Lebenden und Eintritt nach dem Tod; nicht
  modelliert.

## Befunde

1. Eine Übertragung ohne schriftliche Zustimmung wird nur durch gerichtliche Ersetzung wirksam, und die gibt es nur für den
   begünstigten Personenkreis, ohne wichtigen Grund der Weigerung und nicht bei Eisenbahngrundstücken
   (`ersetzung_gdw`).
2. Auf Eisenbahngrundstücken erlischt der Vertrag einer eingetretenen Versorgungsgenussbezieherin mit dem Ende des Jahres,
   in dem der Versorgungsgenuss endet; für Bedienstete ordnet der Text kein Erlöschen an (`erloeschen_bedienstete`).

## Nicht modelliert

* Ob eine Weigerung „ohne wichtigen Grund“ ist, und wer Lebensgefährte nach § 14 Abs 3 zweiter Satz MRG ist: Eingaben.
* Das gerichtliche Ermessen („kann“): Das Modell sagt nur, ob die Ersetzung möglich ist.
* @nicht-modelliert 10011324/p14/abs2/satz2: Zuständigkeit des Bezirksgerichts und Verfahren außer Streitsachen.
-/

-- Modultabelle: §§ 4, 14, 15 Abs 1a und 4, 20 Abs 3 KlGG: Vertragsparteien, Übertragung, gemeinsame Unterpächter, Eisenbahngrundstücke | `ersetzung_gdw`, `erloeschen_bedienstete`

namespace AustrianLawLean.KlGG.Uebertragung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## § 4 und § 20 Abs 3: mit wem ein Generalpachtvertrag geschlossen werden darf -/

/-- Wer den Generalpachtvertrag als Pächter schließt. -/
inductive Vertragspartner where
  | gebietskoerperschaft
  | kleingaertnerverein
  | verbandDerVereine
  /-- Unternehmer; `gibtAnBetriebsangehoerige`: Er gibt die Grundstücke an seine Betriebsangehörigen in Unterpacht weiter. -/
  | unternehmer (gibtAnBetriebsangehoerige : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 4: Partner, mit denen ein Generalpachtvertrag geschlossen werden darf.
    @key 10011324/p4/t1 -/
def partnerZulaessig : Vertragspartner → Bool
  | .gebietskoerperschaft => true
  | .kleingaertnerverein => true
  | .verbandDerVereine => true
  | .unternehmer g => g
  | .andere => false

/-- § 4 mit § 20 Abs 3: Ist der Generalpachtvertrag wegen des Vertragspartners nichtig? Ein bei Inkrafttreten des Gesetzes
    bestehender Vertrag bleibt aufrecht (§ 20 Abs 3 nennt kleingärtnerisch genutzte Grundstücke).
    @key 10011324/p20/abs3 -/
def nichtigWegenPartner (p : Vertragspartner) (bestandBeiInkrafttreten kleingaertnerischGenutzt : Bool) : Bool :=
  !partnerZulaessig p && !(bestandBeiInkrafttreten && kleingaertnerischGenutzt)

/-- Unternehmer nur mit Weitergabe an Betriebsangehörige; ein Altvertrag bleibt aufrecht, wenn das Grundstück
    kleingärtnerisch genutzt wird. -/
theorem partner_beispiele :
    nichtigWegenPartner (.unternehmer true) false false = false ∧
    nichtigWegenPartner (.unternehmer false) false false = true ∧
    nichtigWegenPartner .andere false true = true ∧
    nichtigWegenPartner .andere true true = false ∧
    nichtigWegenPartner .andere true false = true := by
  decide

/-- Ein nach § 4 zulässiger Partner führt nie zur Nichtigkeit, gleich ob Altvertrag. -/
theorem zulaessig_nie_nichtig (p : Vertragspartner) (h : partnerZulaessig p = true) (b k : Bool) :
    nichtigWegenPartner p b k = false := by
  simp [nichtigWegenPartner, h]

/-! ## § 14: Übertragung der Rechte aus dem Unterpachtvertrag -/

/-- An wen übertragen werden soll (§ 14 Abs 2). -/
inductive Erwerber where
  | ehegatte
  | lebensgefaehrte
  | verwandteGeraderLinie
  | wahlkind
  | andere
  deriving DecidableEq, Repr

/-- Der Personenkreis des § 14 Abs 2. -/
def beguenstigt : Erwerber → Bool
  | .andere => false
  | _ => true

/-- Ergebnis zur Ersetzung der Zustimmung: möglich, ausgeschlossen (§ 14 Abs 3), für andere Personen nicht geregelt, oder offen. -/
inductive Ersetzung where
  | moeglich
  | ausgeschlossen
  | wichtigerGrund
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ersetzung := Verfeinerbar.flach .offen

/-- Inkrafttreten der Änderungen der §§ 14 und 15 durch BGBl. I Nr. 147/1999 (Art. IX Z 3: 1. September 1999; vorher nannte
    § 14 Abs 2 keine Lebensgefährten und § 15 hatte keinen Abs 1a). -/
def novelle1999 : Datum := ⟨1999, 9, 1⟩

/-- Der Personenkreis des § 14 Abs 2 am Tag `stichtag`: vor dem 1. September 1999 ohne Lebensgefährten. -/
def beguenstigtAm (stichtag : Datum) (e : Erwerber) : Bool :=
  beguenstigt e && !(e == .lebensgefaehrte && Datum.lt stichtag novelle1999)

/-- § 14 Abs 2 und 3: Kann das Gericht die Zustimmung ersetzen? `stichtag` ist der Tag der Weigerung. Eisenbahngrundstücke schließen die Ersetzung aus (Abs 3);
    Abs 2 nennt nur Ehegatten, Lebensgefährten, Verwandte in gerader Linie und Wahlkinder; bei wichtigem Grund der Weigerung
    nicht; offene Frage nach dem wichtigen Grund bleibt offen. Der Antrag des Kleingärtners ist vorausgesetzt.
    @key 10011324/p14/abs2/satz1, 10011324/p14/abs3 -/
def ersetzungMoeglich (stichtag : Datum) (eisenbahn : Bool) (e : Erwerber) (wichtigerGrund : Wertung) : Ersetzung :=
  if eisenbahn then .ausgeschlossen
  else if !beguenstigtAm stichtag e then .nichtGeregelt
  else match wichtigerGrund with
    | .ja => .wichtigerGrund
    | .nein => .moeglich
    | .offen => .offen

/-- **§ 14 Abs 2 und 3:** Ersetzung möglich genau dann, wenn kein Eisenbahngrundstück, begünstigte Person und kein wichtiger Grund. -/
theorem ersetzung_gdw (d : Datum) (eb : Bool) (e : Erwerber) (w : Wertung) :
    ersetzungMoeglich d eb e w = .moeglich ↔ eb = false ∧ beguenstigtAm d e = true ∧ w = .nein := by
  unfold ersetzungMoeglich
  cases eb <;> cases h : beguenstigtAm d e <;> cases w <;> simp

theorem ersetzung_monoton (d : Datum) (eb : Bool) (e : Erwerber) : Monoton (ersetzungMoeglich d eb e) := by
  intro w w' h
  rcases h with rfl | rfl
  · show Verfeinerbar.Verfeinert _ _
    unfold ersetzungMoeglich
    cases eb <;> cases beguenstigtAm d e <;> cases w' <;> first | exact Or.inl rfl | exact Or.inr rfl
  · exact Or.inr rfl

/-- § 14 Abs 1: Die Übertragung wird wirksam mit der schriftlichen Zustimmung oder mit ihrer gerichtlichen Ersetzung
    (Abs 2). Nach RS0112783 braucht es die Zustimmung auch dann nicht, wenn das Gericht im nachehelichen Aufteilungsverfahren den
    Eintritt des anderen Ehegatten anordnet (§ 87 Abs 2 EheG; Kleingartenparzelle mit Ehewohnung).
    @key 10011324/p14/abs1 -/
def uebertragungWirksam (schriftlicheZustimmung gerichtHatErsetzt aufteilungsanordnungEhewohnung : Bool) : Bool :=
  schriftlicheZustimmung || gerichtHatErsetzt || aufteilungsanordnungEhewohnung

theorem uebertragung_beispiele :
    uebertragungWirksam false false false = false ∧ uebertragungWirksam true false false = true ∧
    uebertragungWirksam false true false = true ∧ uebertragungWirksam false false true = true ∧
    ersetzungMoeglich ⟨2027, 1, 4⟩ false .wahlkind .nein = .moeglich ∧
    ersetzungMoeglich ⟨2027, 1, 4⟩ true .ehegatte .nein = .ausgeschlossen ∧
    ersetzungMoeglich ⟨2027, 1, 4⟩ false .andere .nein = .nichtGeregelt ∧
    ersetzungMoeglich ⟨2027, 1, 4⟩ false .lebensgefaehrte .ja = .wichtigerGrund ∧
    ersetzungMoeglich ⟨2027, 1, 4⟩ false .verwandteGeraderLinie .offen = .offen ∧
    ersetzungMoeglich ⟨1999, 8, 31⟩ false .lebensgefaehrte .nein = .nichtGeregelt ∧
    ersetzungMoeglich ⟨1999, 9, 1⟩ false .lebensgefaehrte .nein = .moeglich ∧
    ersetzungMoeglich ⟨1999, 8, 31⟩ false .ehegatte .nein = .moeglich := by
  decide

/-! ## § 15 Abs 1a: gemeinsame Unterpächter -/

/-- Was nach einem Todesfall mit dem Vertrag geschieht. -/
inductive NachTod where
  /-- Der andere gemeinsame Unterpächter setzt allein fort. -/
  | ueberlebenderSetztFort
  /-- Es gilt § 15 Abs 1: Auflösung, außer eine berechtigte Person erklärt die Fortsetzung (`KlGG.Kuendigung`). -/
  | abs1
  deriving DecidableEq, Repr

/-- § 15 Abs 1a: `todestag` und Zahl der Unterpächter vor dem Todesfall (1 oder 2: Ehegatten oder Lebensgefährten gemeinsam,
    § 3 Abs 2). Für 0 oder mehr als 2 gibt es keinen Fall (`none`); vor dem 1. September 1999 gab es Abs 1a nicht, für zwei
    Unterpächter sagt die damalige Fassung nichts (`none`).
    @key 10011324/p15/abs1a -/
def nachTod (todestag : Datum) : Nat → Option NachTod
  | 1 => some .abs1
  | 2 => if Datum.lt todestag novelle1999 then none else some .ueberlebenderSetztFort
  | _ => none

/-- Stirbt der erste von zwei gemeinsamen Unterpächtern, setzt der andere fort; stirbt auch er, gilt Abs 1. -/
theorem gemeinsam_dann_abs1 :
    nachTod ⟨2027, 1, 4⟩ 2 = some .ueberlebenderSetztFort ∧ nachTod ⟨2027, 1, 4⟩ 1 = some .abs1 ∧
    nachTod ⟨2027, 1, 4⟩ 0 = none ∧ nachTod ⟨2027, 1, 4⟩ 3 = none ∧ nachTod ⟨1999, 8, 31⟩ 2 = none ∧
    nachTod ⟨1999, 9, 1⟩ 2 = some .ueberlebenderSetztFort ∧ nachTod ⟨1999, 8, 31⟩ 1 = some .abs1 := by
  decide

/-! ## § 15 Abs 4: Eisenbahngrundstücke -/

/-- Das Verhältnis der eintretenden Person zum in Betracht kommenden Eisenbahnunternehmen. -/
inductive Bahnbezug where
  | bediensteter
  | versorgungsgenuss
  | keiner
  deriving DecidableEq, Repr

/-- § 15 Abs 4 erster Halbsatz: Ist der Eintritt nach Abs 1 auf Eisenbahngrundstücken nicht durch Abs 4 ausgeschlossen? Die
    Beschränkung gilt nur dort.
    @key 10011324/p15/abs4 -/
def eintrittNichtGesperrt (eisenbahn : Bool) (b : Bahnbezug) : Bool :=
  !eisenbahn || b != .keiner

/-- § 15 Abs 4 zweiter Halbsatz: Endet der Versorgungsgenuss, erlischt der Vertrag mit Ende des Jahres. Für Bedienstete
    nennt der Text kein Erlöschen (`none`). -/
def erloeschenAm (b : Bahnbezug) (endeGenuss : Datum) : Option Datum :=
  match b with
  | .versorgungsgenuss => some ⟨endeGenuss.jahr, 12, 31⟩
  | _ => none

/-- Für Bedienstete ordnet der Text kein Erlöschen an. -/
theorem erloeschen_bedienstete (d : Datum) : erloeschenAm .bediensteter d = none := rfl

theorem eisenbahn_beispiele :
    eintrittNichtGesperrt true .keiner = false ∧ eintrittNichtGesperrt true .bediensteter = true ∧
    eintrittNichtGesperrt true .versorgungsgenuss = true ∧ eintrittNichtGesperrt false .keiner = true ∧
    erloeschenAm .versorgungsgenuss ⟨2027, 1, 1⟩ = some ⟨2027, 12, 31⟩ ∧
    erloeschenAm .versorgungsgenuss ⟨2027, 12, 31⟩ = some ⟨2027, 12, 31⟩ := by
  decide

end AustrianLawLean.KlGG.Uebertragung
