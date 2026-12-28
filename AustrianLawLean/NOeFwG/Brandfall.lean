import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Feuerwehrgesetz 2015: Brandsicherheitswache, Löschgeräte, Pflichten im Brandfall (§§ 22 bis 31)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 27. Dezember 2026. Dokumente:
§ 22 `LNO40015099`, § 24 `LNO40015101`, § 26 `LNO40015103`, § 27 `LNO40015104`, § 29 `LNO40015106`, § 30 `LNO40015107`,
§ 31 `LNO40015108`.

## Geltungsbeginn

Diese Paragraphen seit 1. Jänner 2016 (§ 88 Abs 1; dieselben Dokumente in der Fassung vom 2. Jänner 2016). Die Funktionen
geben davor `none`.

**§ 24 Abs 1 NÖ FG 2015 (Auszug):** „Ausgenommen davon sind Gebäude für Wohnzwecke oder Gebäude mit Büronutzung bzw.
büroähnlicher Nutzung bis zu vier oberirdischen Geschoßen.“
**§ 27 Abs 3 NÖ FG 2015 (Auszug):** „Der Anspruch auf Entschädigung ist bei der Gemeinde geltend zu machen. Darüber ist
innerhalb eines Jahres eine gütliche Einigung anzustreben.“

## Lesarten

* **§ 24 Abs 1:** Die Ausnahme gilt für beide Gründe der Z 1 und Z 2. ‚bis zu vier oberirdischen Geschoßen‘ begrenzt
  jedenfalls die Büronutzung; ob auch Wohngebäude, ist offen (Wohngebäude über vier Geschoße: höchstens `offen`).
  Vorausgesetzt ist die Anhörung des Feuerwehrkommandanten.
* **§ 27 Abs 3:** Die Anrufung des Landesgerichts setzt voraus, dass keine Einigung erzielt wird; ob sie vor Ablauf des
  Jahres zulässig ist, wenn die Einigung schon gescheitert ist, sagt der Text nicht (`offen`).

* **§ 26 Z 1 lit a:** Wer nicht selbst verständigt, obwohl es zumutbar wäre, verletzt die Pflicht. Ob eine schon erfolgte
  Alarmierung davon befreit, sagt der Text nicht; die Eingabe `verstaendigt` entscheidet, wer das Modell anwendet.
* **§ 26 Z 1:** die lit a bis d sind Beispiele (‚insbesondere‘); weitere erforderliche Sofortmaßnahmen sind die Eingabe
  `sonstigeGetroffen`.

## Nicht modelliert

* § 23 (Löschwasser) und § 25 Abs 2 und 3 (Alarmierung): Aufgaben der Gemeinde und des Landes ohne Schwelle.
* § 27 Abs 1 (Hilfeleistung und Duldung gegen Entschädigung, ohne weitere Voraussetzung als Brand oder Gefahr), § 30 Abs 3
  (Brandwache in begründeten Fällen, Kosten beim Interessierten).
* § 28 (Sicherheitsbehörden), § 32 (Ursachenerhebung).
* § 27 Abs 2 (Schonung von Sachwerten), die Höhe der Entschädigung (Eisenbahn-Enteignungsentschädigungsgesetz sinngemäß).
* Die Strafen: `NOeFwG.Strafen`.

@nicht-modelliert 20001094/p24/abs2-3: Kennzeichnung der Geräte durch Hinweisschild, Form durch Verordnung.
@nicht-modelliert 20001094/p27/abs1: Hilfeleistung und Duldung gegen angemessene Entschädigung, ohne Voraussetzung außer Brand oder Gefahr.
@nicht-modelliert 20001094/p27/abs2: Schonung von Sachwerten, ohne Rechtsfolge.
@nicht-modelliert 20001094/p30/abs1: Die Pflicht selbst (unverzüglich sichern, nach der Ursachenermittlung aufräumen); ihre Folgen sind bei Abs 2.
@nicht-modelliert 20001094/p30/abs3: Brandwache in begründeten Fällen, Kosten beim Interessierten.
@nicht-modelliert 20001094/p30/abs4: Sinngemäße Geltung nach örtlichen Gefahren.
@nicht-modelliert 20001094/p22/t1/satz2: Inhalt des Bescheids über die Brandsicherheitswache.
@nicht-modelliert 20001094/p27/abs3/satz1: Ort der Geltendmachung (Gemeinde).
@nicht-modelliert 20001094/p27/abs3/satz4: Verfahrensrecht des Gerichts (Verweis auf das Eisenbahn-Enteignungsentschädigungsgesetz).

## Rechtsprechung

Abfragen ‚feuerpolizeiliche Beschau‘ und ‚NÖ Feuerwehrgesetz Rauchfangkehrer‘ im RIS am 27. Dezember 2026: zu diesen
Paragraphen kein inhaltlicher Treffer. Eine eigene Abfrage je Paragraph gab es nicht.
-/

-- Modultabelle: §§ 22, 24, 26, 27, 29, 30, 31 NÖ FG 2015 (Brandsicherheitswache, Löschgeräte, Pflichten im Brandfall, Entschädigung, Räumung, Brandschutt, Einsatzleiter) | `wohnhaus_ausgenommen`, `entschaedigung_nach_einem_jahr`

namespace AustrianLawLean.NOeFwG.Brandfall

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 88 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2016, 1, 1⟩

/-- § 22 Satz 1: `veranstaltung` heißt: eine Veranstaltung gemäß § 4 Abs 1 NÖ Veranstaltungsgesetz. Bei solchen mit erhöhter Brandgefahr schreibt die Gemeinde dem Veranstalter eine
Brandsicherheitswache mit Bescheid vor.
@key 20001094/p22/t1/satz1 -/
def brandsicherheitswacheVorzuschreiben (tag : Datum) (veranstaltung : Bool) (erhoehteBrandgefahr : Wertung) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else some (Wertung.und (Wertung.ofBool veranstaltung) erhoehteBrandgefahr)

/-- Nutzung eines Gebäudes, soweit die Ausnahme des § 24 Abs 1 darauf abstellt. -/
inductive Nutzung where
  | wohnen
  /-- Büronutzung oder büroähnliche Nutzung. -/
  | buero
  | sonstige
  deriving DecidableEq, Repr

/-- Ein Bauwerk, soweit § 24 Abs 1 darauf abstellt. -/
structure Bauwerk where
  /-- § 24 Abs 1 Z 1: Brandbekämpfung trotz Vorkehrungen nach § 23 erschwert (Gründe a bis d). -/
  bekaempfungErschwert : Wertung
  /-- § 24 Abs 1 Z 2. -/
  erhoehteGefahr : Wertung
  nutzung : Nutzung
  oberirdischeGeschosse : Nat
  gleichwertigNachBauordnung : Bool
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Ist der Eigentümer oder Nutzungsberechtigte mit Bescheid der Gemeinde zur Bereithaltung von
Hilfeeinrichtungen, Geräten und Löschmitteln zu verpflichten (‚ist … zu verpflichten‘)?
@key 20001094/p24/abs1 -/
def geraetePflicht (tag : Datum) (b : Bauwerk) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (if (b.nutzung != .sonstige && decide (b.oberirdischeGeschosse ≤ 4)) || b.gleichwertigNachBauordnung then .nein
    else Wertung.und (if b.nutzung = .wohnen then .offen else .ja)
      (Wertung.oder b.bekaempfungErschwert b.erhoehteGefahr))

/-- Wohn- und Bürogebäude bis zu vier oberirdischen Geschoßen sind ausgenommen, auch wenn die Bekämpfung erschwert ist. -/
theorem wohnhaus_ausgenommen (b : Bauwerk) (h : b.nutzung ≠ .sonstige) (g : b.oberirdischeGeschosse ≤ 4) :
    geraetePflicht ⟨2026, 1, 1⟩ b = some .nein := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide
  have h' : (b.nutzung != .sonstige) = true := by simpa using h
  simp [geraetePflicht, hd, h', g]

/-- § 26 Z 1 lit a bis d, Z 2 und 3: Pflichten jeder Person bei Bränden und Gefahren. Die Angaben zu lit a bis d heißen
‚erfüllt, soweit es etwas zu tun gab‘. -/
structure Verhalten where
  moeglichUndZumutbar : Wertung
  verstaendigt : Bool
  gewarntUndGerettet : Bool
  ersteLoeschhilfe : Bool
  loeschhilfeUnterstuetzt : Bool
  behindert : Bool
  anordnungenBefolgt : Bool
  /-- § 26 Z 1: die übrigen erforderlichen Sofortmaßnahmen neben lit a bis d sind getroffen. -/
  sonstigeGetroffen : Wertung
  deriving DecidableEq, Repr

/-- § 26: Wurden die Pflichten verletzt? Behindern und Nichtbefolgen verletzen immer; die Sofortmaßnahmen der Z 1 nur, soweit
möglich und zumutbar.
@key 20001094/p26/t1
@key 20001094/p26/z1
@key 20001094/p26/z2
@key 20001094/p26/z3 -/
def brandfallPflichtVerletzt (tag : Datum) (v : Verhalten) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.oder (Wertung.ofBool (v.behindert || !v.anordnungenBefolgt))
    (Wertung.und v.moeglichUndZumutbar (Wertung.oder (Wertung.ofBool
      (!v.verstaendigt || !v.gewarntUndGerettet || !v.ersteLoeschhilfe || !v.loeschhilfeUnterstuetzt))
      (Wertung.nicht v.sonstigeGetroffen))))

/-- § 27 Abs 3 Sätze 2 und 3: Darf die Person, die den Nachteil erlitten hat, beim Landesgericht die Festsetzung begehren?
@key 20001094/p27/abs3/satz2
@key 20001094/p27/abs3/satz3 -/
def entschaedigungBegehrbar (geltendmachung tag : Datum) (geeinigt gescheitert : Bool) : Option Wertung :=
  if Datum.lt geltendmachung giltAb then none else
  some (if geeinigt then .nein
    else if Datum.lt (Datum.plusJahre geltendmachung 1) tag then .ja
    else if gescheitert then .offen else .nein)

/-- Nach Ablauf des Jahres ohne Einigung steht der Weg zum Gericht offen. -/
theorem entschaedigung_nach_einem_jahr (g tag : Datum) (s : Bool) (h : Datum.lt g giltAb = false)
    (t : Datum.lt (Datum.plusJahre g 1) tag = true) :
    entschaedigungBegehrbar g tag false s = some .ja := by
  simp [entschaedigungBegehrbar, h, t]

/-- § 29 Z 1: Die Gemeinde darf im Brand- oder Gefahrenfall bei Gefahr im Verzug den Zutritt zu gefährdeten Gebieten und zum
Einsatzbereich verbieten.
@key 20001094/p29/t1
@key 20001094/p29/z1 -/
def gemeindeDarfZutrittVerbieten (tag : Datum) (brandOderGefahr : Bool) (gefahrImVerzug : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (Wertung.und (Wertung.ofBool brandOderGefahr) gefahrImVerzug)

/-- § 29 Z 2: Die sofortige Räumung darf sie nur verfügen, wenn das auf Grund der örtlichen Lage oder des baulichen
Zustandes zum Schutz des Lebens oder der Gesundheit von Menschen oder Tieren erforderlich ist
(`lageOderZustandErfordert`).
@key 20001094/p29/z2 -/
def gemeindeDarfRaeumen (tag : Datum) (brandOderGefahr : Bool) (gefahrImVerzug lageOderZustandErfordert : Wertung) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.und (Wertung.und (Wertung.ofBool brandOderGefahr) gefahrImVerzug) lageOderZustandErfordert)

/-- § 30 Abs 1 und 2: Ohne rechtzeitige Maßnahme trägt die Gemeinde sie mit Bescheid auf; bei Gefahr im Verzug führt sie sie
sofort auf Kosten durch.
@key 20001094/p30/abs2 -/
def gemeindeAuftrag (tag : Datum) (rechtzeitigGetroffen gefahrImVerzug : Bool) : Option (Bool × Bool) :=
  if Datum.lt tag giltAb then none else
  some (!rechtzeitigGetroffen && !gefahrImVerzug, !rechtzeitigGetroffen && gefahrImVerzug)

/-- § 31 Satz 1: Bei Unaufschiebbarkeit trifft der Einsatzleiter der Feuerwehr Maßnahmen nach §§ 29 und 30 mit der Wirkung der
Gemeinde; er darf nur, was die Gemeinde dürfte.
@key 20001094/p31/t1/satz1 -/
def einsatzleiterDarf (tag : Datum) (unaufschiebbar gemeindeDuerfte : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (Wertung.und unaufschiebbar gemeindeDuerfte)

/-- § 31 Satz 2: Von einer solchen Maßnahme hat der Einsatzleiter die Gemeinde zu verständigen. Ergebnis: erfüllt?
@key 20001094/p31/t1/satz2 -/
def einsatzleiterVerstaendigungErfuellt (tag : Datum) (massnahmeGetroffen gemeindeVerstaendigt : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (!massnahmeGetroffen || gemeindeVerstaendigt)

/-! ## Beispiele -/

example : einsatzleiterVerstaendigungErfuellt ⟨2026, 1, 1⟩ true false = some false := by decide +kernel
example : einsatzleiterVerstaendigungErfuellt ⟨2026, 1, 1⟩ true true = some true := by decide +kernel

def beispielHaus : Bauwerk := ⟨.ja, .nein, .wohnen, 4, false⟩

example : geraetePflicht ⟨2026, 1, 1⟩ beispielHaus = some .nein := wohnhaus_ausgenommen _ (by decide) (by decide)
example : geraetePflicht ⟨2026, 1, 1⟩ { beispielHaus with oberirdischeGeschosse := 5 } = some .offen := by decide +kernel
example : geraetePflicht ⟨2026, 1, 1⟩ { beispielHaus with nutzung := .buero, oberirdischeGeschosse := 5 } = some .ja := by
  decide +kernel
example : geraetePflicht ⟨2026, 1, 1⟩ { beispielHaus with nutzung := .sonstige } = some .ja := by decide +kernel
example : geraetePflicht ⟨2026, 1, 1⟩ { beispielHaus with oberirdischeGeschosse := 5, gleichwertigNachBauordnung := true } =
    some .nein := by decide +kernel
example : geraetePflicht ⟨2026, 1, 1⟩ ⟨.nein, .offen, .sonstige, 2, false⟩ = some .offen := by decide +kernel
example : geraetePflicht ⟨2015, 1, 1⟩ beispielHaus = none := by decide +kernel
example : brandsicherheitswacheVorzuschreiben ⟨2026, 1, 1⟩ true .ja = some .ja := by decide +kernel
example : brandsicherheitswacheVorzuschreiben ⟨2026, 1, 1⟩ false .ja = some .nein := by decide +kernel
example : brandsicherheitswacheVorzuschreiben ⟨2026, 1, 1⟩ true .offen = some .offen := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, true, false, true, .ja⟩ = some .nein := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, false, true, true, true, false, true, .ja⟩ = some .ja := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, true, false, true, true, false, true, .ja⟩ = some .ja := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, true, true, false, true, false, true, .ja⟩ = some .ja := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, false, false, true, .ja⟩ = some .ja := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.nein, false, false, false, false, false, true, .ja⟩ = some .nein := by
  decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.nein, true, true, true, true, true, true, .ja⟩ = some .ja := by decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.offen, true, true, true, true, false, false, .ja⟩ = some .ja := by
  decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, true, false, true, .nein⟩ = some .ja := by
  decide +kernel
example : brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, true, false, true, .offen⟩ = some .offen := by
  decide +kernel
example : entschaedigungBegehrbar ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ false false = some .ja :=
  entschaedigung_nach_einem_jahr _ _ _ (by decide) (by decide +kernel)
example : entschaedigungBegehrbar ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ false false = some .nein := by decide +kernel
example : entschaedigungBegehrbar ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ false true = some .offen := by decide +kernel
example : entschaedigungBegehrbar ⟨2026, 3, 2⟩ ⟨2028, 1, 1⟩ true false = some .nein := by decide +kernel
example : gemeindeDarfZutrittVerbieten ⟨2026, 1, 1⟩ true .ja = some .ja := by decide +kernel
example : gemeindeDarfZutrittVerbieten ⟨2026, 1, 1⟩ false .ja = some .nein := by decide +kernel
example : gemeindeDarfRaeumen ⟨2026, 1, 1⟩ true .ja .ja = some .ja := by decide +kernel
example : gemeindeDarfRaeumen ⟨2026, 1, 1⟩ true .ja .nein = some .nein := by decide +kernel
example : gemeindeDarfRaeumen ⟨2026, 1, 1⟩ true .nein .ja = some .nein := by decide +kernel
example : gemeindeAuftrag ⟨2026, 1, 1⟩ false false = some (true, false) := by decide +kernel
example : gemeindeAuftrag ⟨2026, 1, 1⟩ false true = some (false, true) := by decide +kernel
example : gemeindeAuftrag ⟨2026, 1, 1⟩ true true = some (false, false) := by decide +kernel
example : einsatzleiterDarf ⟨2026, 1, 1⟩ .ja .ja = some .ja := by decide +kernel
example : einsatzleiterDarf ⟨2026, 1, 1⟩ .nein .ja = some .nein := by decide +kernel
example : einsatzleiterDarf ⟨2026, 1, 1⟩ .ja .nein = some .nein := by decide +kernel
example : einsatzleiterDarf ⟨2026, 1, 1⟩ .offen .ja = some .offen := by decide +kernel

end AustrianLawLean.NOeFwG.Brandfall
