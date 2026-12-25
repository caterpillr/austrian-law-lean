import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WrBaumSchG.Schutz
import AustrianLawLean.WrBaumSchG.Bewilligung
import AustrianLawLean.WrBaumSchG.Strafen
import AustrianLawLean.VStG.Verjaehrung

/-!
# Wiener Baumschutzgesetz: Beteiligte, Verfahren, Übergang und Verjährung (§§ 1, 4, 5, 10, 13, 15)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). § 1 `LWI40016878`, § 4 `LWI40016879`, § 5
`LWI40016880`, § 10 `LWI40005411`, § 13 `LWI40016888`, § 15 `LWI40005417`. Frühere Fassungen (abgefragt mit Stand 1. 6. 2023):
§ 1 `LWI40005401`, § 4 `LWI40005404`, § 13 `LWI40013206`.

Zitate:
* **§ 4 Abs 2:** „Die Bewilligung ist in jedem Falle auf das unumgänglich notwendige Ausmaß zu beschränken.“
* **§ 5 Abs 1:** „Antragsberechtigt für eine Bewilligung nach § 4 ist der Grundeigentümer (Bauberechtigte). Im Falle der
  Bestandgabe oder sonstigen Überlassung zur Nutzung ist unbeschadet allfälliger zivilrechtlicher Verpflichtungen auch der
  Bestandnehmer oder sonstige Nutzungsberechtigte zur Antragstellung berechtigt.“
* **§ 5 Abs 4:** „Die Bewilligungsbescheide haben dingliche Wirkung.“
* **§ 10:** „Kommt dem Magistrat zur Kenntnis, daß ohne vorherige Bewilligung Eingriffe im Sinne des § 3 vorgenommen werden, so ist
  unbeschadet eines allfälligen Strafverfahrens mit Bescheid (§ 57 AVG 1950) die sofortige Einstellung der auf die Beeinträchtigung
  oder Entfernung von Bäumen gerichteten Arbeiten zu verfügen.“
* **§ 13 Abs 4** (Auszug): „wenn und soweit sie es bei der Auswahl oder der Überwachung der Aufsichtsperson an der erforderlichen
  Sorgfalt haben fehlen lassen oder wenn die strafbare Handlung mit ihrem Wissen begangen worden ist. Der Bauführer und sein
  Betriebsleiter sind in solchen Fällen auch dann strafbar, wenn der Täter selbst nicht bestraft werden kann.“
* **§ 13 Abs 6a** (Auszug): „so beginnen die Verjährungsfristen gemäß § 31 Abs. 1 und 2 Verwaltungsstrafgesetz 1991, BGBl.
  Nr. 52/1991, in der Fassung BGBl. I Nr. 88/2023, erst mit der Durchführung der erforderlichen Erhaltungsmaßnahmen oder der
  Beseitigung des Eingriffs zu laufen.“
* **§ 13 Abs 3 früher** (`LWI40013206`): „mit Geldstrafe von 700 Euro bis zu 42 000 Euro, im Fall der Uneinbringlichkeit mit
  Ersatzfreiheitsstrafe bis zu sechs Wochen, in den Fällen der Z 5 bis 7 mit Geldstrafe bis zu 7 000 Euro“.
* **§ 15:** „Der Magistrat hat vor Erlassung eines Bescheides gemäß § 4 dem örtlich zuständigen Bezirksvorsteher innerhalb einer
  Frist von zwei Wochen Gelegenheit zur Stellungnahme zu geben.“
* **§ 1 Abs 2 früher** (`LWI40005401`): „3. Obstbäume;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS).

## Geltungsbeginn

Die Neufassung LGBl. Nr. 19/2024 gilt rückwirkend ab 15. 1. 2024 (§ 19 Abs 4), § 13 Abs 1 bis 3 und Abs 6 bis 6b nicht
rückwirkend: Die neue Fassung des § 13 gilt laut RIS ab 16. 4. 2024. Die Vorfassungen sind ab 1. 1. 2014 belegt.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BaumschutzG Wr"` bei `Vwgh`, `Vfgh`, `Justiz` und `Lvwg` (siehe `WrBaumSchG.Ersatz`).

* VwGH 25. 3. 1985, 85/10/0040, ECLI:AT:VWGH:1985:1985100040.X01: Der Antragsteller, und nur er, ist Partei; dem
  Bezirksvorsteher kommt keine Parteistellung zu.
* VwGH 24. 11. 1997, 97/10/0209, ECLI:AT:VWGH:1997:1997100209.X01: kein Recht des Nachbarn auf Erhaltung des Baumbestandes oder
  auf Teilnahme am Verfahren.
* VwGH 15. 4. 1980, 3402/79, ECLI:AT:VWGH:1980:1979003402.X01: Wem der Eigentümer nur gestattet hat, ein Bauvorhaben zu planen
  und Bewilligungen zu betreiben, ist kein ‚sonstiger Nutzungsberechtigter‘.
* VwGH 27. 4. 2000, 2000/10/0009, ECLI:AT:VWGH:2000:2000100009.X05: Mit dem Grundstück gehen Rechte und Pflichten aus dem
  Bescheid, auch die Ersatzpflanzung, auf den Rechtsnachfolger über.
* VwGH 3. 7. 2000, 99/10/0278, ECLI:AT:VWGH:2000:1999100278.X01: Ein an eine nicht verfügungsberechtigte Person erteilter Bescheid
  ist rechtswidrig, aber wirksam; er bindet den Grundeigentümer nicht.
* VwGH 3. 7. 2000, 99/10/0278, ECLI:AT:VWGH:2000:1999100278.X02: »Die Nichtbefolgung eines Ersatzpflanzungsauftrages ist ein Unterlassungsdelikt; das strafbare Verhalten dauert solange an, solange die Ersatzpflanzung nicht vorgenommen wird.«
* VwGH 19. 10. 1998, 98/10/0203, ECLI:AT:VWGH:1998:1998100203.X01: Betriebsleiter nach Abs 4 ist nur, wer auf der Baustelle
  Anordnungen treffen und durchsetzen kann.
* VwGH 16. 6. 2026, Ra 2023/10/0421, ECLI:AT:VWGH:2026:RA2023100421.L01: Auch abgestorbene Bäume mit 40 cm Stammumfang sind
  geschützt. `Schutz.geschuetzt` fragt nicht, ob der Baum lebt, und entspricht dem.
* VwGH 3. 9. 2001, 2000/10/0109, ECLI:AT:VWGH:2001:2000100109.X04: Ob eine Bewilligung erteilt hätte werden können, ist
  unerheblich; es zählt, ob sie erteilt war.

## Befunde

* **Zwei Fassungen der Strafen (`strafrahmen_wechsel`):** Vor dem 16. 4. 2024 reicht der Rahmen für Z 1 bis 4 von 700 bis 42.000
  Euro, danach von 1.000 bis 70.000 Euro (*Lesart:* § 1 Abs 2 VStG, der alte, mildere Rahmen gilt für alte Taten; bei
  fortdauerndem Verhalten zählt dessen Ende).
* **Die alte Obstbaumausnahme ist anders gefasst (`vogelkirsche_alt_offen`):** Bis 2024 stand nur „Obstbäume“; ob die Vogelkirsche
  darunter fiel und ob sie damit weiter war, ist offen.
* **Verjährung beginnt spät (`verjaehrung_ab_behebung`):** Bei Eingriffen und Entfernungen ab dem 16. 4. 2024 läuft sie erst mit
  der Behebung oder Ersatzpflanzung (bei Entfernungen im Modell nur, wenn eine Ersatzpflanzung erforderlich ist, sonst
  `offen`); beim unterlassenen Ersatzpflanzen galt das schon nach der Rechtsprechung.
* **Der bloße Nachbar ist nie Partei (`blosser_nachbar_nie_partei`, ausgewiesen).**

**Annahmen und Lesarten:**
* *Lesart (§ 4 Abs 2 mit 2003/10/0283):* Die Bewilligung geht nie über den Antrag hinaus und nie über das Notwendige.
* *Lesart (§ 15):* Die Behörde darf erst nach Ablauf der zwei Wochen entscheiden; kommt die Stellungnahme früher, lässt das Gesetz
  offen, ob schon dann.
* *Lesart (§ 4 Abs 3, Vorfassung):* Unter das damals genannte Kulturpflanzenschutzgesetz (LGBl. Nr. 21/1949) fallen auch
  Maßnahmen nach dem späteren Wiener Pflanzenschutzrecht.
* *Lesart (§ 13 Abs 6a, 6b, Übergang):* Die neuen Regeln gelten für Taten ab dem 16. 4. 2024.

## Nicht modelliert

* § 5 Abs 2 und 3 (Unterlagen, Bescheidinhalt), § 11a (in `Bewilligung`), § 12 (Zutritt und Auskunft), § 13 Abs 6 (Hemmung durch ein
  Gerichtsverfahren: `VStG.Verjaehrung` nimmt nicht eingerechnete Tage als Eingabe), Abs 7 (privatrechtliche Ansprüche), Abs 8,
  § 13a (Inhalt der Maßnahmen), §§ 16 und 17 (Zuständigkeit), die Verordnungen, auf die § 4 Abs 3 verweist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 5, 10, 13, 15 Wiener Baumschutzgesetz | `strafrahmen_wechsel`, `verjaehrung_ab_behebung`, `anhoerung_grenze`

namespace AustrianLawLean.WrBaumSchG.Verfahren

open Grundlagen.Wertung Grundlagen

/-! ## § 1 früher: Obstbäume -/

/-- § 1 Abs 2 Z 3 nach der am Stichtag geltenden Fassung: Ist der Baum als Obstbaum ausgenommen? Ab dem 15. 1. 2024 nach der
    Liste (`Schutz.Art.obstbaum`); davor stand nur „Obstbäume“: Für die Arten der heutigen Liste `ja` (*Lesart* nach dem
    Wortsinn), für die Vogelkirsche und alle nicht einzeln geführten Arten `offen`. Vor 2014 `offen`. -/
def obstbaumAm (stichtag : Datum) (art : Schutz.Art) : Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then .offen
  else if Datum.lt stichtag ⟨2024, 1, 15⟩ then
    match art with
    | a => if a.obstbaum then .ja else .offen
  else Wertung.ofBool art.obstbaum

/-- Befund: Die Vogelkirsche ist heute kein Obstbaum; für die alte Fassung sagt das Modell weder ja noch nein. -/
theorem vogelkirsche_alt_offen :
    obstbaumAm ⟨2024, 1, 14⟩ .vogelkirsche = .offen ∧ obstbaumAm ⟨2024, 1, 15⟩ .vogelkirsche = .nein ∧
    obstbaumAm ⟨2020, 1, 1⟩ .walnuss = .ja ∧ obstbaumAm ⟨2026, 1, 1⟩ .walnuss = .ja ∧
    obstbaumAm ⟨2020, 1, 1⟩ .andere = .offen ∧ obstbaumAm ⟨2000, 1, 1⟩ .walnuss = .offen := by
  decide

/-! ## § 4 Abs 2 und § 5: Umfang, Antrag, Partei -/

/-- § 4 Abs 2: Bewilligte Bäume bei `beantragt` beantragten und `notwendig` unumgänglich notwendigen. -/
def bewilligtesAusmass (beantragt notwendig : Nat) : Nat := min beantragt notwendig

/-- Ausgewiesen (Eigenschaft von `min`): Nie mehr als beantragt und nie mehr als notwendig. -/
theorem ausmass_begrenzt (b n : Nat) : bewilligtesAusmass b n ≤ b ∧ bewilligtesAusmass b n ≤ n := by
  unfold bewilligtesAusmass
  omega

/-- Befund: Bei 5 beantragten und 3 notwendigen Bäumen 3, bei 2 beantragten und 3 notwendigen 2. -/
theorem ausmass_faelle : bewilligtesAusmass 5 3 = 3 ∧ bewilligtesAusmass 2 3 = 2 := by decide

/-- Stellung zum Grundstück oder zum Verfahren. -/
inductive Stellung where
  | grundeigentuemer
  | bauberechtigt
  | bestandnehmer
  | sonstigNutzungsberechtigt
  /-- Nur die Gestattung, zu planen und Bewilligungen zu betreiben (VwGH 3402/79). -/
  | planungsgestattet
  | nachbar
  | bezirksvorsteher
  /-- Eigentümer eines fremden Grundes, der der Ersatzpflanzung dort zugestimmt hat (§ 6 Abs 3). -/
  | zustimmenderEigentuemer
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Antragsberechtigt. -/
def antragsberechtigt : Stellung → Bool
  | .grundeigentuemer | .bauberechtigt | .bestandnehmer | .sonstigNutzungsberechtigt => true
  | _ => false

/-- Befund: Mieter und Pächter sind antragsberechtigt, wem nur das Planen gestattet ist oder wer Nachbar ist, nicht. -/
theorem baum_antrag_faelle :
    antragsberechtigt .bestandnehmer = true ∧ antragsberechtigt .sonstigNutzungsberechtigt = true ∧
    antragsberechtigt .grundeigentuemer = true ∧ antragsberechtigt .bauberechtigt = true ∧
    antragsberechtigt .planungsgestattet = false ∧ antragsberechtigt .nachbar = false := by
  decide

/-- Parteistellung im Bewilligungsverfahren nach § 4 (VwGH 85/10/0040, 97/10/0209; § 6 Abs 3 letzter Satz, ab 15. 1. 2024, für den
    zustimmenden Eigentümer und nur im Hinblick auf Art und Standort der Ersatzpflanzung). `hatAntragGestellt` sagt, ob die
    Person den Antrag gestellt hat. -/
def partei (stichtag : Datum) (s : Stellung) (hatAntragGestellt : Bool) : Bool :=
  (hatAntragGestellt && antragsberechtigt s) ||
  (s == .zustimmenderEigentuemer && !Datum.lt stichtag ⟨2024, 1, 15⟩)

/-- Ausgewiesen (entfaltet die Definition): Als bloßer Nachbar ist niemand Partei, auch nicht mit eigenem Antrag. Wer der Ersatzpflanzung auf seinem Grund zustimmt,
    ist mit der Stellung `zustimmenderEigentuemer` einzugeben, auch wenn er zugleich Nachbar ist. -/
theorem blosser_nachbar_nie_partei (d : Datum) (a : Bool) : partei d .nachbar a = false ∧ partei d .bezirksvorsteher a = false := by
  cases a <;> simp [partei, antragsberechtigt]

/-- Befund: Wer antragsberechtigt ist und beantragt, ist Partei, ohne Antrag nicht; der zustimmende Eigentümer erst seit 2024. -/
theorem baum_partei_faelle :
    partei ⟨2026, 1, 1⟩ .grundeigentuemer true = true ∧ partei ⟨2026, 1, 1⟩ .grundeigentuemer false = false ∧
    partei ⟨2024, 1, 15⟩ .zustimmenderEigentuemer false = true ∧ partei ⟨2024, 1, 14⟩ .zustimmenderEigentuemer false = false := by
  decide

/-- § 5 Abs 4 mit VwGH 2000/10/0009 und 99/10/0278: Geht die Pflicht aus dem Bescheid auf den neuen Verfügungsberechtigten über?
    Ja, wenn der Bescheid an eine verfügungsberechtigte Person ging; der an eine andere erteilte bindet den Eigentümer nicht. -/
def pflichtGehtUeber (bescheidAnBerechtigten verfuegungsuebergang : Bool) : Bool :=
  bescheidAnBerechtigten && verfuegungsuebergang

/-- Befund: Ersatzpflichten wandern mit der Verfügungsmacht über das Grundstück, außer der Bescheid ging an eine nicht berechtigte Person. -/
theorem pflicht_uebergang_faelle :
    pflichtGehtUeber true true = true ∧ pflichtGehtUeber false true = false ∧ pflichtGehtUeber true false = false := by decide

/-- § 15: Darf der Bescheid am `bescheid` ergehen, wenn dem Bezirksvorsteher am `gelegenheit` Gelegenheit zur Stellungnahme mit
    zwei Wochen Frist gegeben wurde und `stellungnahme` sagt, ob sie schon eingelangt ist? Das Fristende verschiebt sich nach § 33
    Abs 2 AVG (*Lesart*: Verfahrensfrist). Nach Ablauf `ja`; vorher ohne Stellungnahme `nein`, mit Stellungnahme `offen`. Für eine Gelegenheit vor 2014 (nicht belegt)
    `offen`. -/
def bescheidNachAnhoerung (gelegenheit bescheid : Datum) (stellungnahme : Bool) : Wertung :=
  if Datum.lt gelegenheit ⟨2014, 1, 1⟩ then .offen else
  let ende := Grundlagen.Fristende.Regel.avg33.ende Grundlagen.Fristende.argKalender (Datum.toTag (gelegenheit.plusTage 14))
  if ende.spaet < Datum.toTag bescheid then .ja
  else if stellungnahme then .offen
  else .nein

/-- Befund: Am 14. Tag (Montag) noch nicht, am Tag danach ja; endet die Frist rechnerisch an einem Samstag (21. 3. 2026), darf erst
    nach dem Montag entschieden werden; mit früher Stellungnahme offen. -/
theorem anhoerung_grenze :
    bescheidNachAnhoerung ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ false = .nein ∧
    bescheidNachAnhoerung ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false = .ja ∧
    bescheidNachAnhoerung ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ false = .nein ∧
    bescheidNachAnhoerung ⟨2026, 3, 7⟩ ⟨2026, 3, 24⟩ false = .ja ∧
    bescheidNachAnhoerung ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ true = .offen ∧
    bescheidNachAnhoerung ⟨1999, 3, 2⟩ ⟨1999, 6, 1⟩ false = .offen := by
  decide +kernel

/-! ## § 4 Abs 3 und § 10 -/

/-- Weshalb der Baum entfernt werden muss. -/
inductive Entfernungsgrund where
  /-- Maßnahmen nach dem Pflanzenschutzrecht (früher: Kulturpflanzenschutzgesetz). -/
  | pflanzenschutz
  /-- Unionsliste invasiver Arten in Verbindung mit dem IAG. -/
  | invasiveArt
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Folge für Bewilligung und Anzeige. -/
inductive Pflanzenschutzverfahren where
  /-- Keine Bewilligung, aber Anzeige mindestens zwei Wochen vorher (rechtzeitig oder nicht). -/
  | anzeige (rechtzeitig : Bool)
  /-- Keine Bewilligung (Kulturpflanzenschutzgesetz), keine Anzeige nach diesem Gesetz. -/
  | ohneAnzeige
  /-- § 4 Abs 3 nahm diesen Fall damals nicht aus. -/
  | nichtAusgenommen
  /-- Vor 2014: nicht belegt. -/
  | nichtBelegt
  deriving DecidableEq, Repr

/-- § 4 Abs 3, mit Vorfassung: Bis 14. 1. 2024 waren nur Maßnahmen nach dem Kulturpflanzenschutzgesetz ausgenommen, ohne Anzeige. -/
def pflanzenschutzVerfahren (grund : Entfernungsgrund) (anzeigeAm entfernung : Datum) : Pflanzenschutzverfahren :=
  if Datum.lt entfernung ⟨2014, 1, 1⟩ then .nichtBelegt
  else if Datum.lt entfernung ⟨2024, 1, 15⟩ then
    match grund with
    | .pflanzenschutz => .ohneAnzeige
    | .invasiveArt => .nichtAusgenommen
  else .anzeige (Bewilligung.anzeigeRechtzeitig anzeigeAm entfernung)

/-- Befund: Seit dem 15. 1. 2024 ist anzuzeigen; davor war nur der Pflanzenschutz ausgenommen, und ohne Anzeige. -/
theorem baum_bewilligung_pflanzenschutz_faelle :
    pflanzenschutzVerfahren .pflanzenschutz ⟨2026, 5, 1⟩ ⟨2026, 5, 15⟩ = .anzeige true ∧
    pflanzenschutzVerfahren .invasiveArt ⟨2026, 5, 2⟩ ⟨2026, 5, 15⟩ = .anzeige false ∧
    pflanzenschutzVerfahren .pflanzenschutz ⟨2023, 5, 2⟩ ⟨2023, 5, 3⟩ = .ohneAnzeige ∧
    pflanzenschutzVerfahren .invasiveArt ⟨2023, 5, 2⟩ ⟨2023, 5, 3⟩ = .nichtAusgenommen := by
  decide

/-- § 10: Ist die sofortige Einstellung der Arbeiten mit Bescheid zu verfügen? `eingriff`: ein Eingriff im Sinne des § 3 wird
    vorgenommen; `bewilligt`: eine vorherige Bewilligung liegt vor. -/
def einstellen (eingriff : Wertung) (bewilligt : Bool) : Wertung :=
  if bewilligt then .nein else eingriff

/-- Befund: Mit Bewilligung wird nicht eingestellt, ohne sie genau dann, wenn ein Eingriff vorliegt. -/
theorem einstellen_faelle :
    einstellen .ja false = .ja ∧ einstellen .ja true = .nein ∧ einstellen .nein false = .nein ∧
    einstellen .offen false = .offen := by decide

/-! ## § 13: Bauführer, Strafrahmen und Verjährung -/

/-- Die Person nach § 13 Abs 4. -/
inductive Bauleitung where
  /-- Der Bauführer. -/
  | baufuehrer
  /-- Der Betriebsleiter; die Angabe sagt, ob er auf der Baustelle Anordnungen treffen und durchsetzen kann (VwGH 98/10/0203). -/
  | betriebsleiter (anordnungsbefugt : Bool)
  deriving DecidableEq, Repr

/-- § 13 Abs 4: Ist die Person strafbar, wenn im Zuge einer Bauführung eine Übertretung nach Abs 2 begangen wird? Ja bei Wissen oder
    bei fehlender Sorgfalt bei Auswahl oder Überwachung; auf die Bestrafbarkeit des Täters kommt es nicht an. `nein` heißt nur:
    nicht nach Abs 4. -/
def bauleitungStrafbar (imZugeBauarbeiten : Bool) (wer : Bauleitung) (sorgfaltsmangel wissen : Wertung) : Wertung :=
  if !imZugeBauarbeiten || wer == .betriebsleiter false then .nein else Wertung.oder sorgfaltsmangel wissen

/-- Befund: Wissen genügt, auch wenn die Sorgfalt offen ist; die Anordnungsbefugnis wird nur beim Betriebsleiter verlangt. -/
theorem bauleitung_faelle :
    bauleitungStrafbar true .baufuehrer .nein .ja = .ja ∧ bauleitungStrafbar true .baufuehrer .nein .nein = .nein ∧
    bauleitungStrafbar true (.betriebsleiter true) .offen .nein = .offen ∧
    bauleitungStrafbar true (.betriebsleiter false) .ja .ja = .nein ∧
    bauleitungStrafbar false .baufuehrer .ja .ja = .nein := by
  decide

/-- Der Tag, seit dem die neue Fassung des § 13 gilt. -/
def strafenNeu : Datum := ⟨2024, 4, 16⟩

/-- § 13 Abs 3 nach der zur Tatzeit geltenden Fassung (*Lesart*, § 1 Abs 2 VStG; nur der Rahmen, nicht, ob das Verhalten damals schon tatbestandsmäßig war): ab dem 16. 4. 2024 `Strafen.rahmen`; davor
    700 bis 42.000 Euro (Z 1 bis 4) bzw. bis 7.000 Euro (Z 5 bis 7). Die Z 8 gab es davor nicht; vor 2014 nicht belegt: `none`. -/
def rahmenAm (tatEnde : Datum) (u : Strafen.Uebertretung) : Option Strafen.Rahmen :=
  if Datum.lt tatEnde ⟨2014, 1, 1⟩ then none
  else if Datum.lt tatEnde strafenNeu then
    if u = .wiederherstellung then none
    else some (if u.schwer then ⟨70000, 4200000, 6⟩ else ⟨0, 700000, 2⟩)
  else some (Strafen.rahmen u)

/-- Befund: Die alte und die neue Obergrenze, an der Grenze der Fassungen. -/
theorem strafrahmen_wechsel :
    rahmenAm ⟨2024, 4, 15⟩ .entfernungOhneBewilligung = some ⟨70000, 4200000, 6⟩ ∧
    rahmenAm ⟨2024, 4, 16⟩ .entfernungOhneBewilligung = some ⟨100000, 7000000, 6⟩ ∧
    rahmenAm ⟨2024, 4, 15⟩ .anzeigepflicht = some ⟨0, 700000, 2⟩ ∧
    rahmenAm ⟨2024, 4, 15⟩ .wiederherstellung = none ∧ rahmenAm ⟨2013, 12, 31⟩ .anzeigepflicht = none := by
  decide

/-- Befund: Der alte Rahmen ist nirgends strenger als der neue, für jede Übertretung, die es schon gab. -/
theorem alter_rahmen_milder (u : Strafen.Uebertretung) (h : u ≠ .wiederherstellung) :
    ∀ r, rahmenAm ⟨2023, 1, 1⟩ u = some r →
      r.mindest ≤ (Strafen.rahmen u).mindest ∧ r.hoechst ≤ (Strafen.rahmen u).hoechst := by
  cases u <;> first | exact absurd rfl h | decide

/-- Beginn der Verjährungsfristen. -/
inductive Verjaehrungsbeginn where
  /-- Die Fristen laufen ab dieser Tat. -/
  | ab (tat : VStG.Verjaehrung.Tat)
  /-- Die Fristen laufen noch nicht: Die Behebung oder Pflanzung steht aus. -/
  | nochNicht
  /-- Das Modell entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 6a, 6b und VwGH 99/10/0278: Beginn der Verjährungsfristen. `tatEnde`: Ende der Handlung; `behoben`: Tag der
    Erhaltungsmaßnahme, Beseitigung oder Ersatzpflanzung, falls erfolgt; `ersatzErforderlich`: ob beim Entfernen ohne Bewilligung eine
    Ersatzpflanzung erforderlich ist (sonst sagt Abs 6b nichts: `offen`). Für die unterlassene Ersatzpflanzung dauert das
    strafbare Verhalten bis zur Pflanzung. Der späte Beginn nach Abs 6a und 6b gilt für Taten ab dem 16. 4. 2024 (*Lesart*,
    § 19 Abs 4). Ob das Fällen vor der Baubeginnsanzeige eine „unzulässige Durchführung einer Maßnahme“ im Sinn des Abs 6a ist,
    ist offen. Das Verhindern der Ersatzpflanzung (Z 4 zweiter Fall) ist nicht erfasst. -/
def verjaehrungsTat (u : Strafen.Uebertretung) (tatEnde : Datum) (behoben : Option Datum) (ersatzErforderlich : Bool) :
    Verjaehrungsbeginn :=
  let spaet : Verjaehrungsbeginn := (behoben.map fun d => Verjaehrungsbeginn.ab ⟨d, none⟩).getD .nochNicht
  let ab : Verjaehrungsbeginn := .ab ⟨tatEnde, none⟩
  match u with
  | .ersatzpflanzungUnterlassen => spaet
  | .erhaltungspflicht | .verbotenerEingriff => if Datum.lt tatEnde strafenNeu then ab else spaet
  | .entfernungOhneBewilligung =>
    if Datum.lt tatEnde strafenNeu then ab else if ersatzErforderlich then spaet else .offen
  | .vorBaubeginnsanzeige => if Datum.lt tatEnde strafenNeu then ab else .offen
  | _ => ab

/-- Befund: Bei einer Fällung nach neuem Recht beginnt die Frist erst mit der Ersatzpflanzung; ohne Pflanzung läuft sie nicht.
    Nach altem Recht zählt das Fällen. Die unterlassene Ersatzpflanzung verjährt unabhängig vom Datum erst ab der Pflanzung. -/
theorem verjaehrung_ab_behebung :
    verjaehrungsTat .entfernungOhneBewilligung ⟨2025, 3, 1⟩ none true = .nochNicht ∧
    verjaehrungsTat .entfernungOhneBewilligung ⟨2025, 3, 1⟩ (some ⟨2027, 1, 4⟩) true = .ab ⟨⟨2027, 1, 4⟩, none⟩ ∧
    verjaehrungsTat .entfernungOhneBewilligung ⟨2025, 3, 1⟩ none false = .offen ∧
    verjaehrungsTat .entfernungOhneBewilligung ⟨2023, 3, 1⟩ none true = .ab ⟨⟨2023, 3, 1⟩, none⟩ ∧
    verjaehrungsTat .ersatzpflanzungUnterlassen ⟨2016, 3, 1⟩ none true = .nochNicht ∧
    verjaehrungsTat .vorBaubeginnsanzeige ⟨2025, 3, 1⟩ none true = .offen ∧
    verjaehrungsTat .anzeigepflicht ⟨2025, 3, 1⟩ none true = .ab ⟨⟨2025, 3, 1⟩, none⟩ := by
  decide

/-- Anwendung: Aus der Tat folgt mit `VStG.Verjaehrung` das Ende der Jahresfrist; ein Jahr nach der Pflanzung am 4. 1. 2027 ist
    der 4. 1. 2028. -/
example : VStG.Verjaehrung.verfolgungsfristEnde none ⟨⟨2027, 1, 4⟩, none⟩ = Datum.toTag ⟨2028, 1, 4⟩ := by
  decide +kernel

end AustrianLawLean.WrBaumSchG.Verfahren
