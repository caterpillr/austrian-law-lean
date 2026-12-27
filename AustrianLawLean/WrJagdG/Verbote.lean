import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Wiener Jagdgesetz: Treibjagd, Waffen, Nachtjagd, verbotene Methoden und Jagdgatter (§§ 87 bis 90a)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 27. Dezember 2026. Wiener Jagdgesetz, Gesetzesnummer 20000437.
Dokumentnummern: § 87 (`LWI40008273`), § 88 (`LWI40013738`), § 89 (`LWI40014118`), § 90 (`LWI40008276`), § 90a (`LWI40011581`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 89 Abs 1 (Auszug):** „Das Erlegen von Wild bei Nacht, das ist die Zeit von einer Stunde nach Sonnenuntergang bis eine Stunde vor
  Sonnenaufgang, ist verboten. Ausgenommen von diesem Verbot ist die Jagd auf Schwarz- und Raubwild.“
* **§ 89 Abs 2 (Auszug):** „Die Verbote des § 90 Abs. 1 Z 4, 6 und 7 finden keine Anwendung bei der Bejagung von Schwarzwild durch
  Jagdaufseher“
* **§ 90 Abs 3:** „Es ist verboten, Wild aus Flugzeugen oder fahrenden Kraftfahrzeugen zu erlegen oder zu fangen.“
* **§ 90 Abs 2 (Auszug):** „von Booten mit einer Antriebsgeschwindigkeit von mehr als 5 km/Stunde aus gejagt oder gefangen werden“
* **§ 90a (Auszug):** „Die Errichtung von Jagdgattern (Jagdgehegen) ist verboten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 87 gilt in der gelesenen Fassung ab 1. Jänner 2014, § 88 ab 14. Dezember 2019, § 89 ab 23. Juli 2020, § 90 ab 1. Jänner 2014, § 90a ab 5. April 2017. Vorher `none`. Die frühere Fassung
des § 89 (1. Jänner 2014 und 22. Juli 2020 gelesen) verbot auch künstliche Lichtquellen und Restlichtaufheller; vor 2017 gab es
§ 90a in dieser Form nicht. Beides ist nicht modelliert.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (VwGH, Rechtssätze, Normen „JagdG Wr §89“ und „§90“: je 0 Treffer).

## Befunde

* **Schwarz- und Raubwild bei Nacht (`raubwild_nachts`):** Für diese gilt das Nachtverbot nicht.
* **Kurs oder Jagdaufseher (`nachtzielhilfe_schwarzwild`):** Die Verbote der Lichtquellen und Zielbeleuchtung (§ 90 Abs 1 Z 4, 6 und 7)
  entfallen bei Schwarzwild nur für Jagdaufseher und für Jagdausübungsberechtigte mit nachgewiesenem Schulungskurs.

## Nicht modelliert

* Das Waffengesetz und das Kriegsmaterialgesetz: Ein `nein` von `waffeVerboten` sagt nur, dass § 88 die Waffe nicht verbietet.
* Weitere Ausnahmen durch Verordnung (§ 89 Abs 1), Kursinhalt (Abs 3), Abs 4 (gleichwertiger Kurs als Teil der Eingabe `kurs`),
  § 90 Abs 6 (Verordnung).
* Die Strafen (§ 129) stehen in `WrJagdG.Abschuss`.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000437/p89/abs3: Kursangebot und Kursinhalt des Landesjagdverbandes.
* @nicht-modelliert 20000437/p89/abs4: Gleichwertiger Kurs; Teil der Eingabe `kurs`.
* @nicht-modelliert 20000437/p90/abs6: Verordnungsermächtigung für Fallen.
-/

-- Modultabelle: §§ 87 bis 90a Wiener Jagdgesetz: Nachtjagd, verbotene Methoden und Mittel, Selbstfangfallen, Jagdgatter | `nachtzielhilfe_schwarzwild`, `raubwild_nachts`

namespace AustrianLawLean.WrJagdG.Verbote

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gilt die Regel ab `von` am Tag `d`? -/
def giltAb (von d : Datum) : Bool := Datum.le von d

/-- Über 60 Minuten ja, darunter nein, genau 60 offen. -/
def ueberStunde (minuten : Nat) : Wertung :=
  if 60 < minuten then ja else if minuten < 60 then nein else offen

/-- § 89 Abs 1: Ist das Erlegen zu diesem Zeitpunkt wegen Nacht verboten? `untergang`: Minuten seit Sonnenuntergang, `aufgang`:
    Minuten bis Sonnenaufgang. Schwarz- und Raubwild ausgenommen, ebenso eine Ausnahme durch Verordnung. `none` vor dem 23. Juli 2020.
    @key 20000437/p89/abs1 -/
def nachtjagdVerboten (d : Datum) (schwarzOderRaubwild verordnungsAusnahme : Bool) (untergang aufgang : Nat) : Option Wertung :=
  if ¬ giltAb ⟨2020, 7, 23⟩ d then none
  else some <| if schwarzOderRaubwild || verordnungsAusnahme then nein else (ueberStunde untergang).und (ueberStunde aufgang)

/-- Methoden und Mittel nach § 90 Abs 1. -/
inductive Methode where
  | lebendeLocktiere
  | tonband
  | elektroschock
  | lichtquelle
  | spiegel
  | zielbeleuchtung
  | nachtzielvisier
  | sprengstoff
  | netzNichtSelektiv
  | falleNichtUnversehrt
  | armbrust
  | gift
  | begasen
  /-- Schlinge, Leimrute, Haken, Netz oder Fangfalle (Federwild). -/
  | schlingeFalle
  deriving DecidableEq, Repr

/-- Welche der Z 1 bis 13 des Abs 1 gelten: für Haarwild alle; für Federwild die Z 1 bis 8 und 12 und dazu Schlingen, Leimruten, Haken,
    Netze und Fangfallen (Abs 2). -/
def erfasst (federwild : Bool) : Methode → Bool
  | .netzNichtSelektiv => true
  | .falleNichtUnversehrt => true
  | .armbrust | .begasen => !federwild
  | .schlingeFalle => federwild
  | _ => true

/-- Ob § 89 Abs 2 die Z 4, 6 und 7 für diese Person bei Schwarzwild aufhebt. -/
def nachtzielBefreit (schwarzwild jagdaufseher ausuebungsberechtigt kurs : Bool) : Bool :=
  schwarzwild && (jagdaufseher || (ausuebungsberechtigt && kurs))

/-- Worauf gejagt wird, soweit § 90 und § 89 Abs 2 unterscheiden. -/
inductive Zielart where
  | schwarzwild
  | anderesHaarwild
  | federwild
  deriving DecidableEq, Repr

/-- § 90 Abs 1 und 2 mit § 89 Abs 2: Ist die Methode beim Fangen oder Erlegen verboten? Die Befreiung gilt für die Z 4, 6 und 7.
    Steht die Methode für diese Wildart nicht auf der Liste, regeln Abs 1 und 2 sie nicht (`none`); ebenso vor 2014. § 89 Abs 2 gilt
    in dieser Form erst ab dem 23. Juli 2020; davor ist die Bejagung von Schwarzwild mit den Mitteln der Z 4, 6 und 7 nicht erfasst (`none`).
    @key 20000437/p90/abs1
    @key 20000437/p90/abs2
    @key 20000437/p89/abs2 -/
def methodeVerboten (d : Datum) (m : Methode) (z : Zielart) (jagdaufseher ausuebungsberechtigt kurs : Bool) : Option Bool :=
  let federwild := z = .federwild
  let schwarzwild := z = .schwarzwild
  let nachtmittel := m = .lichtquelle || m = .zielbeleuchtung || m = .nachtzielvisier
  if ¬ giltAb ⟨2014, 1, 1⟩ d ∨ !erfasst federwild m ∨ (schwarzwild && nachtmittel && !giltAb ⟨2020, 7, 23⟩ d) then none
  else some (!(nachtzielBefreit schwarzwild jagdaufseher ausuebungsberechtigt kurs && nachtmittel))

/-- Womit geschossen oder gefangen wird (§ 90 Abs 2 bis 4). -/
inductive Lage where
  | flugzeug
  | fahrendesKfz
  /-- Boot mit dieser Antriebsgeschwindigkeit in km/h; nur beim Federwild (Abs 2). -/
  | boot (kmh : Nat)
  | selbstschuss

/-- § 90 Abs 2 bis 4: verbotene Jagdlagen. Boote regelt Abs 2 nur für Federwild (`none` sonst und vor 2014).
    @key 20000437/p90/abs2
    @key 20000437/p90/abs3
    @key 20000437/p90/abs4 -/
def lageVerboten (d : Datum) (federwild : Bool) : Lage → Option Bool
  | l =>
    if ¬ giltAb ⟨2014, 1, 1⟩ d then none
    else
      match l with
      | .flugzeug | .fahrendesKfz | .selbstschuss => some true
      | .boot kmh => if federwild then some (decide (5 < kmh)) else none

/-- Arten, die § 90 Abs 5 nennt. -/
inductive Fallenwild where
  | wildkaninchen | dachs | fuchs | bisamratte | steinmarder | sonstiges
  deriving DecidableEq, Repr

/-- § 90 Abs 5: Darf das Wild in geeigneten Selbstfang-Vorrichtungen (ausgenommen Totschlagsfallen und Schlingen) gefangen werden?
    Das Ergebnis sagt nur, ob die Befugnis des Abs 5 den Fang deckt, nicht ob er auch sonst (Schonzeit, Methoden) erlaubt ist.
    `gefaehrdet`: an einer Stelle, wo Menschen oder Nutztiere gefährdet werden können. `none` vor 2014.
    @key 20000437/p90/abs5 -/
def selbstfangBefugt (d : Datum) (w : Fallenwild) (geeignet totschlagOderSchlinge gefaehrdet : Bool) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none
  else some (w != .sonstiges && geeignet && !totschlagOderSchlinge && !gefaehrdet)

/-- § 90a Abs 2: Jagdgatter ist ein allseitig gegen das Ein- und Auswechseln von Wild umfriedetes Jagdgebiet, das ausschließlich der
    Ausübung der Jagd dient.
    @key 20000437/p90a/abs2 -/
def istJagdgatter (allseitigUmfriedet ausschliesslichJagdzweck : Wertung) : Wertung := allseitigUmfriedet.und ausschliesslichJagdzweck

/-- § 90a: Ist das Errichten eines Jagdgatters oder das Bejagen zu Jagdzwecken gezüchteter Tiere verboten? `none` vor dem 5. April 2017.
    `jagdgatter`: nach `istJagdgatter`.
    @key 20000437/p90a/abs1
    @key 20000437/p90a/abs3 -/
def gatterVerboten (d : Datum) (jagdgatter gezuechtetFuerJagd : Bool) : Option Bool :=
  if ¬ giltAb ⟨2017, 4, 5⟩ d then none else some (jagdgatter || gezuechtetFuerJagd)

/-! ## Treibjagd (§ 87) -/

/-- § 87 letzter Satz: Treibjagd ist eine Jagd mit mehr als vier Schützen und mehr als vier Treibern.
    @key 20000437/p87/abs3 -/
def istTreibjagd (schuetzen treiber : Nat) : Bool := decide (4 < schuetzen) && decide (4 < treiber)

/-- § 87 Satz 1: Unmündige (unter 14) dürfen bei Treibjagden nicht Treiber sein. `none` vor 2014.
    @key 20000437/p87/abs1 -/
def treiberUnmuendigVerboten (d geburt : Datum) (treibjagd : Bool) : Option Bool :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none else some (treibjagd && !Datum.vollendetAmAnfang geburt d 14)

/-- § 87 Satz 2: keine Treibjagd an Sonn- und Feiertagen während des vormittägigen Gottesdienstes, außer eine Störung ist
    ausgeschlossen. **Annahme:** es ist eine Treibjagd nach § 87 Abs 3 (`istTreibjagd`). `none` vor 2014.
    @key 20000437/p87/abs2/satz1 -/
def treibjagdGottesdienstVerboten (d : Datum) (sonnOderFeiertag waehrendVormittagsGottesdienst : Bool)
    (stoerungAusgeschlossen : Wertung) : Option Wertung :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none
  else some ((Wertung.ofBool (sonnOderFeiertag && waehrendVormittagsGottesdienst)).und stoerungAusgeschlossen.nicht)

/-- § 87 Satz 3: keine Treibjagd vor dem 15. September, ausgenommen Streifen auf Rebhühner und Wachteln. Der Wortlaut nennt kein
    Bezugsjahr. Ab dem 15. September steht der Satz nicht entgegen; im Frühjahr und Sommer davor ist die Treibjagd verboten. Im Jänner und
    in der übrigen Zeit der vorangegangenen Wintersaison (`inWintersaison`: Die Jagd fällt noch in diese Saison) ist offen, ob der
    15. September des Jahres oder der vergangene gemeint ist. Wo die Saison endet, sagt das Gesetz nicht. Ob eine Treibjagd nach § 87 Abs 3
    vorliegt, prüft `istTreibjagd`. `none` vor 2014.
    @key 20000437/p87/abs2/satz2 -/
def treibjagdZuFrueh (d : Datum) (streifeRebhuhnWachtel inWintersaison : Bool) : Option Wertung :=
  if ¬ giltAb ⟨2014, 1, 1⟩ d then none
  else some <|
    if streifeRebhuhnWachtel then nein
    else if decide (9 < d.monat) || (decide (d.monat = 9) && decide (15 ≤ d.tag)) then nein
    else if d.monat = 1 || inWintersaison then offen
    else ja

/-! ## Waffen (§ 88) -/

/-- Waffen, soweit § 88 sie unterscheidet. -/
inductive Waffe where
  | faustfeuer | randfeuer
  /-- Gewehr mit Patronenhülse dieser Länge in Millimetern. -/
  | gewehr (huelseMm : Nat)
  | schnellfeuer
  /-- halbautomatisches Gewehr; kann es ein Magazin für mehr als zwei Patronen aufnehmen? -/
  | halbautomat (grossesMagazinMoeglich : Bool) (huelseMm : Nat)
  | luftdruck | abschraubstutzen | getarnt

/-- § 88: Ist die Waffe für dieses Wild verboten? Faustfeuer-, Randfeuerwaffen und Gewehre mit Hülsen unter 40 mm nur beim
    Schalenwild (die Hülsenlänge auch bei Halbautomaten); die übrigen genannten überhaupt. `gutZustand`: Schusswaffen müssen in gutem Zustande sein. `none` vor dem
    14. Dezember 2019.
    @key 20000437/p88/abs1
    @key 20000437/p88/abs2/satz2
    @key 20000437/p88/abs3 -/
def waffeVerboten (d : Datum) (schalenwild gutZustand : Bool) (w : Waffe) : Option Bool :=
  if ¬ giltAb ⟨2019, 12, 14⟩ d then none
  else some <|
    !gutZustand ||
      match w with
      | .faustfeuer | .randfeuer => schalenwild
      | .gewehr mm => schalenwild && decide (mm < 40)
      | .halbautomat gross mm => gross || (schalenwild && decide (mm < 40))
      | .schnellfeuer | .luftdruck | .abschraubstutzen | .getarnt => true

/-- § 88 Satz 2: Schalenwild darf nur mit der Kugel erlegt werden. `none` vor dem 14. Dezember 2019.
    @key 20000437/p88/abs2/satz1 -/
def geschossVerboten (d : Datum) (schalenwild kugel : Bool) : Option Bool :=
  if ¬ giltAb ⟨2019, 12, 14⟩ d then none else some (schalenwild && !kugel)

/-! ## Sätze -/

theorem waffen_und_kugel :
    waffeVerboten ⟨2026, 7, 1⟩ true true (.gewehr 39) = some true ∧ waffeVerboten ⟨2026, 7, 1⟩ true true (.gewehr 40) = some false ∧
    waffeVerboten ⟨2026, 7, 1⟩ false true .faustfeuer = some false ∧ waffeVerboten ⟨2026, 7, 1⟩ true true .randfeuer = some true ∧
    waffeVerboten ⟨2026, 7, 1⟩ false true (.halbautomat true 50) = some true ∧
    waffeVerboten ⟨2026, 7, 1⟩ false true (.halbautomat false 50) = some false ∧
    waffeVerboten ⟨2026, 7, 1⟩ true true (.halbautomat false 39) = some true ∧ waffeVerboten ⟨2026, 7, 1⟩ true true (.halbautomat false 40) = some false ∧
    waffeVerboten ⟨2026, 7, 1⟩ false false (.gewehr 50) = some true ∧
    geschossVerboten ⟨2026, 7, 1⟩ true false = some true ∧ geschossVerboten ⟨2026, 7, 1⟩ false false = some false := by decide

theorem treibjagd_grenzen :
    istTreibjagd 5 5 = true ∧ istTreibjagd 4 5 = false ∧ istTreibjagd 5 4 = false ∧
    treiberUnmuendigVerboten ⟨2026, 10, 31⟩ ⟨2012, 11, 1⟩ true = some true ∧
    treiberUnmuendigVerboten ⟨2026, 11, 1⟩ ⟨2012, 11, 1⟩ true = some false ∧
    treibjagdZuFrueh ⟨2026, 9, 14⟩ false false = some ja ∧ treibjagdZuFrueh ⟨2026, 9, 15⟩ false false = some nein ∧
    treibjagdZuFrueh ⟨2026, 1, 10⟩ false false = some offen ∧ treibjagdZuFrueh ⟨2026, 2, 10⟩ false true = some offen ∧
    treibjagdZuFrueh ⟨2026, 2, 10⟩ false false = some ja ∧ treibjagdZuFrueh ⟨2026, 8, 1⟩ true false = some nein ∧
    treibjagdGottesdienstVerboten ⟨2026, 11, 1⟩ true true nein = some ja ∧
    treibjagdGottesdienstVerboten ⟨2026, 11, 1⟩ true true ja = some nein ∧
    treibjagdZuFrueh ⟨2026, 10, 10⟩ false false = some nein := by decide +kernel


theorem raubwild_nachts (u a : Nat) : nachtjagdVerboten ⟨2026, 7, 1⟩ true false u a = some nein := by
  have h : giltAb ⟨2020, 7, 23⟩ ⟨2026, 7, 1⟩ = true := by decide
  simp [nachtjagdVerboten, h]

theorem nacht_beispiele_wien :
    nachtjagdVerboten ⟨2026, 7, 1⟩ false false 61 61 = some ja ∧ nachtjagdVerboten ⟨2026, 7, 1⟩ false false 61 59 = some nein ∧
    nachtjagdVerboten ⟨2026, 7, 1⟩ false false 60 61 = some offen ∧ nachtjagdVerboten ⟨2020, 7, 22⟩ false false 61 61 = none := by decide

theorem nachtzielhilfe_schwarzwild :
    methodeVerboten ⟨2026, 7, 1⟩ .zielbeleuchtung .schwarzwild true false false = some false ∧
    methodeVerboten ⟨2026, 7, 1⟩ .zielbeleuchtung .schwarzwild false true true = some false ∧
    methodeVerboten ⟨2026, 7, 1⟩ .zielbeleuchtung .schwarzwild false true false = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ .zielbeleuchtung .anderesHaarwild true true true = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ .sprengstoff .schwarzwild true true true = some true ∧
    methodeVerboten ⟨2020, 7, 22⟩ .zielbeleuchtung .schwarzwild true false false = none ∧
    methodeVerboten ⟨2020, 7, 23⟩ .zielbeleuchtung .schwarzwild true false false = some false ∧
    methodeVerboten ⟨2020, 7, 22⟩ .sprengstoff .schwarzwild true false false = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ .lichtquelle .schwarzwild true false false = some false := by decide

theorem federwild_liste :
    methodeVerboten ⟨2026, 7, 1⟩ .armbrust .federwild false false false = none ∧
    methodeVerboten ⟨2026, 7, 1⟩ .armbrust .anderesHaarwild false false false = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ .schlingeFalle .federwild false false false = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ .netzNichtSelektiv .federwild false false false = some true ∧
    methodeVerboten ⟨2026, 7, 1⟩ .gift .federwild false false false = some true := by decide

theorem fangfalle_federwild :
    methodeVerboten ⟨2026, 7, 1⟩ .falleNichtUnversehrt .federwild false false false = some true := by decide

theorem boot_grenze :
    lageVerboten ⟨2026, 7, 1⟩ true (.boot 5) = some false ∧ lageVerboten ⟨2026, 7, 1⟩ true (.boot 6) = some true ∧
    lageVerboten ⟨2026, 7, 1⟩ false (.boot 30) = none ∧ lageVerboten ⟨2026, 7, 1⟩ false .fahrendesKfz = some true := by decide

theorem falle_beispiele :
    selbstfangBefugt ⟨2026, 7, 1⟩ .fuchs true false false = some true ∧ selbstfangBefugt ⟨2026, 7, 1⟩ .fuchs true true false = some false ∧
    selbstfangBefugt ⟨2026, 7, 1⟩ .sonstiges true false false = some false ∧
    gatterVerboten ⟨2026, 7, 1⟩ true false = some true ∧ gatterVerboten ⟨2026, 7, 1⟩ false false = some false ∧
    gatterVerboten ⟨2017, 4, 4⟩ true false = none ∧ istJagdgatter ja ja = ja ∧ istJagdgatter ja nein = nein ∧
    istJagdgatter nein ja = nein ∧ istJagdgatter offen ja = offen := by decide

end AustrianLawLean.WrJagdG.Verbote
