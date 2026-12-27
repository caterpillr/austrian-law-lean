import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Jagdgesetz 2000: sachliche Jagdverbote (§ 68)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 27. Dezember 2026. Kärntner Jagdgesetz 2000, Gesetzesnummer 20000013.
Dokumentnummern: § 61a (`LKT40012046`), § 68 (`LKT40020208`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 61a Abs 3 (Auszug):** „Werden in Bescheiden nach Abs. 2 Fütterungsaufträge für einen vor dem 1. Jänner liegenden Zeitraum erteilt, darf – unabhängig von Jagdgebietsgrenzen – im Umkreis von 400 m um die Rotwildfütterung nur Wild erlegt oder gefangen werden, das infolge einer Verletzung großen Qualen oder Siechtum ausgesetzt oder krank oder seuchenverdächtig ist.“
* **§ 68 Abs 1 Z 1 (Auszug):** „halbautomatische Kugel- oder Schrotjagdwaffen, deren Magazin mehr als zwei Patronen aufnehmen kann“
* **§ 68 Abs 1 Z 2 (Auszug):** „auf Schalenwild und Murmeltiere ist darüber hinaus auch der Schrotschuß verboten; der Fangschuß mit der
  Faustfeuerwaffe und der Fangschuß mit Schrot im besiedelten Gebiet sind erlaubt“
* **§ 68 Abs 1 Z 13 (Auszug):** „Schalenwild in einem Umkreis von 200 m von beschickten Fütterungen zu erlegen, sofern nicht § 61a
  Abs. 3 anzuwenden ist.“
* **§ 68 Abs 1 Z 16 (Auszug):** „ausgenommen von diesem Verbot ist die Jagd auf Schwarzwild, Auer-, Birk- und Rackelhahnen, Wildgänse,
  Wildenten und Waldschnepfen;“
* **§ 68 Abs 1 Z 18:** „die Brackenjagd in der Zeit vom 1. Jänner bis 30. September auszuüben;“
* **§ 68 Abs 1 Z 21:** „Personen unter 14 Jahren als Treiber zu verwenden;“
* **§ 68 Abs 1 Z 22:** „Wild innerhalb von vier Wochen vor Beginn der für dieses Wild festgesetzten Jagdzeit auszusetzen;“
* **§ 68 Abs 1 Z 23 (Auszug):** „innerhalb einer Zone von 100 m entlang der Jagdgebietsgrenze ohne schriftliche Zustimmung“
* **§ 68 Abs 1 Z 24 (Auszug):** „eine Bodenfläche von mehr als 2 m2 haben, wobei bei rechteckigen Formen die Längsseite 1,60 m nicht
  überschreiten darf“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 68 gilt in der gelesenen Fassung ab 18. März 2025; vorher geben die Funktionen `none`. Die Fassung vom 17. März 2025 erlaubte
Drohnen nicht zur Kitzrettung und hatte keine Ausnahme für Wärmebild-Handgeräte; sie ist nicht modelliert. Die Anlage 1 enthält alte Übergangsfristen für bestehende Hochsitze (Z 24, 25) und für Bewilligungen
nach Abs 3; sie sind abgelaufen.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (VwGH, Rechtssätze, Norm „JagdG Krnt 2000 §68“: 4 Treffer).
* **VwGH 2004/03/0182** (8. 6. 2006, ECLI:AT:VWGH:2006:2004030182.X01): Eine strafbare Übertretung bei nicht wenigstens an einer
  Breitseite zur Hälfte offenen Hochsitzen liegt erst vor, wenn ein Bescheid die Herstellung des rechtmäßigen Zustands aufgetragen hat
  und nicht befolgt wurde. Ergangen zur früheren Fassung der Z 24.

## Befunde

* **Schrot (`schrot_grenze`):** Auf Schalenwild und Murmeltiere ist auch der Schrotschuss verboten, der Fangschuss mit Schrot nur im
  besiedelten Gebiet erlaubt.
* **Hochsitz (`hochsitz_grenzen`, `hochsitz_ohne_bescheid_offen`):** Ob schon ein zu großer, aber nicht beheizbarer Hochsitz verboten
  ist, lässt der Wortlaut („a, oder b, und c“) offen; ohne nicht befolgten Bescheid bleibt auch die Strafbarkeit offen.
* **Schwarzwild und Licht (`lappjagd_elterntiere_licht`):** Die Seuchenausnahme des Abs 1b nennt Z 9 (künstliche Lichtquellen) nicht.

## Spannungen

### Ein Verbot des § 68 Abs 1 und eine Strafbarkeit erst nach nicht befolgtem Bescheid
**Art:** Einschränkung

**Wortlaut:** § 98 Abs 1 Z 1 K-JG zählt die Übertretung von „68 Abs. 1 bis 1b“ unter die Verwaltungsübertretungen (`LKT40020221`).

**Rechtsprechung:** VwGH 2004/03/0182, 8. 6. 2006, ECLI:AT:VWGH:2006:2004030182.X01: »Eine strafbare Übertretung des Krnt JagdG 2000 im
Hinblick auf die Errichtung oder Aufrechterhaltung von nicht wenigstens an einer Breitseite mindestens zur Hälfte offenen Hochsitzen
liegt erst dann vor, wenn dem Jagdausübungsberechtigten mit Bescheid der Bezirksverwaltungsbehörde die Herstellung des rechtmäßigen
Zustandes aufgetragen wurde«.

**Modell:** `hochsitzStrafbar` gibt ohne nicht befolgten Bescheid `offen`: die Entscheidung erging zu einer früheren Fassung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 24: ob „beheizbar“ (lit c) ein weiteres selbständiges Merkmal ist oder zu lit a oder b hinzutreten muss.
* Z 9 und Abs 1b: künstliche Lichtquelle als „Vorrichtungen zur Beleuchtung der Ziele“.

## Nicht modelliert

* § 61a außer Abs 3 Satz 1 (Fütterungsaufträge und ihr Verfahren).
* § 68 Abs 1 Z 4 bis 7, 14, 15, 19, 20, 25 (Fanggeräte, Gift, Gefährdungsverbote, Baustoffe); die übrigen Absätze stehen unten.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p61a/abs1: Art des Futters (nicht Gegenstand).
* @nicht-modelliert 20000013/p61a/abs2: Fütterungsaufträge durch Bescheid samt Verfahren.
* @nicht-modelliert 20000013/p61a/abs3/satz2-2: Verfahren für andere Jagdgebiete im 400-m-Umkreis.
* @nicht-modelliert 20000013/p61a/abs4: nicht Gegenstand.
* @nicht-modelliert 20000013/p68/abs1/satz1: Einleitungssatz der Verbotsliste.
* @nicht-modelliert 20000013/p68/abs1/z4: Fanggeräte; welche zulässig sind, bestimmt die Verordnung nach Abs 6.
* @nicht-modelliert 20000013/p68/abs1/z5: Gefährdung durch aufgestellte Fanggeräte (reine Wertung).
* @nicht-modelliert 20000013/p68/abs1/z6: Schlingen; Verbot ohne weitere Voraussetzung.
* @nicht-modelliert 20000013/p68/abs1/z7: Vergiften; Verbot ohne weitere Voraussetzung.
* @nicht-modelliert 20000013/p68/abs1/z10: Entfallen.
* @nicht-modelliert 20000013/p68/abs1/z14: Störung der öffentlichen Ruhe und Gefährdung (reine Wertung).
* @nicht-modelliert 20000013/p68/abs1/z15: „nächste Umgebung“ von Heil- und Erholungsstätten ist nicht beziffert.
* @nicht-modelliert 20000013/p68/abs1/z19: Nester, Gelege und Brutstätten; Verbote ohne berechenbare Voraussetzung.
* @nicht-modelliert 20000013/p68/abs1/z20: Gefährdung des Weideviehs (reine Wertung).
* @nicht-modelliert 20000013/p68/abs1/z25: Baustoffe von Hochsitzen und Fütterungen (Wertung „natürlich, angepasst“).
* @nicht-modelliert 20000013/p68/abs1c: Ausnahmen durch Verordnung der Landesregierung.
* @nicht-modelliert 20000013/p68/abs3a: Weitere Voraussetzungen der Abzugeisen-Bewilligung (Kontrolle, Person des Bewerbers).
* @nicht-modelliert 20000013/p68/abs3b: Kennzeichnung der Abzugeisen durch die Jägerschaft.
* @nicht-modelliert 20000013/p68/abs3c: Warnzeichen (ohne Schwelle oder Frist).
* @nicht-modelliert 20000013/p68/abs3d: Verordnungsermächtigung.
* @nicht-modelliert 20000013/p68/abs3e: Entfallen.
* @nicht-modelliert 20000013/p68/abs3g: Überwachung durch den Landesjägermeister.
* @nicht-modelliert 20000013/p68/abs4: Verordnung für Schutzgebiete.
* @nicht-modelliert 20000013/p68/abs5: Verordnung über Mindestenergiewerte.
* @nicht-modelliert 20000013/p68/abs6: Verordnung über Fanggeräte.
-/

-- Modultabelle: § 68 Kärntner Jagdgesetz 2000: verbotene Waffen, Munition und Methoden, Fütterungsradius, Nachtjagd, Brackenjagd, Treiber, Aussetzen, Hochsitze | `schrot_grenze`, `hochsitz_ohne_bescheid_offen`

namespace AustrianLawLean.KtnJG.Verbote

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

def giltAb68 (d : Datum) : Bool := Datum.le ⟨2025, 3, 18⟩ d

/-- § 68 Abs 1 Z 1: halbautomatische Kugel- oder Schrotjagdwaffe mit Magazin für mehr als zwei Patronen. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z1 -/
def halbautomatVerboten (d : Datum) (magazin : Nat) : Option Bool :=
  if ¬ giltAb68 d then none else some (decide (2 < magazin))

/-- Waffen der Z 1, die zur Jagdausübung „jedenfalls nicht verwendet werden“ dürfen, und andere. -/
inductive Waffe where
  | vollautomatisch | luftdruck | zimmerstutzen
  /-- über das für Jagdzwecke übliche Maß hinaus zum Zusammenklappen, Verkürzen oder schnellen Zerlegen eingerichtet. -/
  | zerlegbar
  | faustfeuer (fangschuss : Bool)
  /-- Gewehr, dessen Aussehen verändert ist, um es unkenntlich zu machen. -/
  | getarnt
  /-- andere Waffe: für die Jagd auf Wild bestimmt; in einwandfreiem Zustand. -/
  | sonstige (bestimmt einwandfrei : Bool)

/-- § 68 Abs 1 Z 1 mit Z 2 (Fangschuss): Ist die Waffe verboten? Bei sonstigen Waffen nennt der Satz die, die „nicht für die Verwendung bei der Jagd auf Wild bestimmt sind und sich
    nicht in einwandfreiem“ Zustand befinden: fehlt beides, ja; fehlt nur eines, `offen`. Halbautomaten
    stehen in `halbautomatVerboten`. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z1 -/
def waffeVerboten (d : Datum) : Waffe → Option Wertung
  | w =>
    if ¬ giltAb68 d then none
    else some <|
      match w with
      | .vollautomatisch | .luftdruck | .zimmerstutzen | .zerlegbar | .getarnt => ja
      | .faustfeuer fangschuss => Wertung.ofBool (!fangschuss)
      | .sonstige bestimmt gut => if bestimmt && gut then nein else if !bestimmt && !gut then ja else offen

/-- Schussarten nach § 68 Abs 1 Z 2. -/
inductive Geschoss where
  | postenBleiBolzenPfeil
  | schrot
  | kugel
  deriving DecidableEq, Repr

/-- § 68 Abs 1 Z 2: Ist der Schuss verboten? Posten, gehacktes Blei, Bolzen und Pfeile immer; Schrot auf Schalenwild und Murmeltiere,
    außer beim Fangschuss mit Schrot im besiedelten Gebiet. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z2 -/
def schussVerboten (d : Datum) (g : Geschoss) (schalenwildOderMurmel fangschuss besiedelt : Bool) : Option Bool :=
  if ¬ giltAb68 d then none
  else some <|
    match g with
    | .postenBleiBolzenPfeil => true
    | .schrot => schalenwildOderMurmel && !(fangschuss && besiedelt)
    | .kugel => false

/-- § 68 Abs 1 Z 3: Patronen ohne ausreichende, schnell tötende Wirkung auf Schalenwild. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z3 -/
def patroneVerboten (d : Datum) (schalenwild : Bool) (wirkungAusreichend : Wertung) : Option Wertung :=
  if ¬ giltAb68 d then none
  else some (if schalenwild then wirkungAusreichend.nicht else nein)

/-- § 68 Abs 1 Z 8 und 8a sowie Abs 1b: Infrarot- und elektronische Zielgeräte, Zielbeleuchtung und Nachtsicht-Visiere sind
    verboten; Handgerät-Wärmebildkameras nicht. Bei Schwarzwild erlaubt, wenn zur Verhinderung einer Tierseuche erforderlich und durch
    den Inhaber einer gültigen Jagdkarte mit nachgewiesenen Kenntnissen. Die Verordnung nach Abs 1c ist nicht erfasst. `none` vor dem
    18. März 2025.
    @key 20000013/p68/abs1/z8
    @key 20000013/p68/abs1/z8a
    @key 20000013/p68/abs1b -/
def nachtzielhilfeVerboten (d : Datum) (handWaermebild schwarzwild seucheErforderlich jagdkarteMitKenntnis : Bool) : Option Bool :=
  if ¬ giltAb68 d then none
  else some (!handWaermebild && !(schwarzwild && seucheErforderlich && jagdkarteMitKenntnis))

/-- Weitere Mittel nach § 68 Abs 1 Z 8, 8a und 12. -/
inductive Mittel where
  /-- Drohne; `kitzrettung`: zur Kitzrettung. -/
  | drohne (kitzrettung : Bool)
  | sprengstoff | gas | strom
  /-- Betäubungs- oder Lähmungsmittel; `bewilligt`: Ausnahme der Bezirksverwaltungsbehörde nach Abs 2. -/
  | betaeubung (bewilligt : Bool)
  | leimrute | haken | lockvogelGeblendet | tonband | spiegelBlendung
  /-- elektrische oder elektronische Vorrichtung, die töten oder betäuben kann. -/
  | elektrischToetend
  | abklingeln
  | treibjagdMondschein

/-- § 68 Abs 1 Z 8, 8a und 12 mit Abs 2: Ist das Mittel verboten? `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z8
    @key 20000013/p68/abs1/z8a
    @key 20000013/p68/abs1/z12
    @key 20000013/p68/abs2 -/
def mittelVerboten (d : Datum) : Mittel → Option Bool
  | m =>
    if ¬ giltAb68 d then none
    else some <|
      match m with
      | .drohne kitzrettung => !kitzrettung
      | .betaeubung bewilligt => !bewilligt
      | _ => true

/-- § 68 Abs 1 Z 9: Künstliche Lichtquellen beim Fangen oder Erlegen sind verboten. Abs 1b nennt Z 9 nicht, wohl aber
    „Vorrichtungen zur Beleuchtung der Ziele“ aus Z 8a; ob eine solche Lichtquelle zur Schwarzwildbejagung unter den Voraussetzungen
    des Abs 1b erlaubt ist, bleibt offen. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z9 -/
def lichtquelleVerboten (d : Datum) (zielbeleuchtungNachAbs1b : Bool) : Option Wertung :=
  if ¬ giltAb68 d then none else some (if zielbeleuchtungNachAbs1b then offen else ja)

/-- § 68 Abs 1 Z 11: Schüsse aus Kraft-, Luftfahrzeugen, Motorbooten, Seilbahnen und anderen maschinell betriebenen Fahrzeugen.
    `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z11 -/
def schussAusFahrzeugVerboten (d : Datum) (maschinenkraft : Bool) : Option Bool :=
  if ¬ giltAb68 d then none else some maschinenkraft

/-- § 68 Abs 1 Z 12: Lappjagd innerhalb von 300 m (einschließlich) von der Jagdgebietsgrenze. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z12 -/
def lappjagdVerboten (d : Datum) (meterZurGrenze : Nat) : Option Bool :=
  if ¬ giltAb68 d then none else some (decide (meterZurGrenze ≤ 300))

/-- § 68 Abs 1 Z 17: Bejagen der für die Aufzucht notwendigen Elterntiere in den Setz- und Brutzeiten bis zum Selbständigwerden der
    Jungtiere, nicht bei seuchenkranken oder -verdächtigen Stücken. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z17 -/
def elterntierVerboten (d : Datum) (setzOderBrutzeit fuerAufzuchtNoetig seuche : Bool) : Option Bool :=
  if ¬ giltAb68 d then none else some (setzOderBrutzeit && fuerAufzuchtNoetig && !seuche)

/-- § 68 Abs 1a: Gilt das Verbot der Ziffer für jedermann, nicht nur bei der Jagdausübung? Z 22, 23, 25 und, für das Errichten, Z 24.
    @key 20000013/p68/abs1a -/
def giltFuerJedermann (ziffer : Nat) (errichten : Bool) : Bool :=
  ziffer = 22 || ziffer = 23 || (ziffer = 24 && errichten) || ziffer = 25

/-- § 68 Abs 3: Eine Bewilligung für Abzugeisen ist auf höchstens fünf Jahre zu beschränken. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs3 -/
def abzugeisenDauerZulaessig (d : Datum) (jahre : Nat) : Option Bool :=
  if ¬ giltAb68 d then none else some (decide (jahre ≤ 5))

/-- § 68 Abs 3f: Muss die Bewilligung widerrufen werden? Bei Fang eines anderen Tieres als Raubwild oder umherstreifender Katze, wenn
    ein gefangenes Tier nicht sofort getötet wurde oder Menschen, Nutz- oder Haustiere gefährdet wurden. `none` vor 2025.
    @key 20000013/p68/abs3f -/
def abzugeisenWiderruf (d : Datum) (anderesTier nichtSofortGetoetet gefaehrdung : Bool) : Option Bool :=
  if ¬ giltAb68 d then none else some (anderesTier || nichtSofortGetoetet || gefaehrdung)

/-- § 68 Abs 1 Z 13 mit § 61a Abs 3: Ist das Erlegen wegen der Nähe zu einer Fütterung verboten? Ohne Auftrag nach § 61a Abs 3:
    Schalenwild im Umkreis von 200 m (einschließlich) um eine beschickte Fütterung. `auftragVorJaenner`: Ein Bescheid erteilt einen
    Fütterungsauftrag für einen vor dem 1. Jänner liegenden Zeitraum, und `meter` misst von dieser Rotwildfütterung; dann darf im
    Umkreis von 400 m nur krankes, leidendes oder seuchenverdächtiges Wild (`krank`) erlegt werden, gleich welcher Art. `false` heißt
    nur: nach diesen Sätzen nicht verboten. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z13
    @key 20000013/p61a/abs3/satz1 -/
def fuetterungVerboten (d : Datum) (schalenwild beschickt auftragVorJaenner krank : Bool) (meter : Nat) : Option Bool :=
  if ¬ giltAb68 d then none
  else some <|
    if auftragVorJaenner then !krank && decide (meter ≤ 400)
    else schalenwild && beschickt && decide (meter ≤ 200)

/-- Wild, soweit § 68 Abs 1 Z 16 es unterscheidet. -/
inductive Nachtwild where
  | schalenwild | schwarzwild | federwild | auerBirkRackelhahn | gansOderEnte | waldschnepfe | sonstiges
  deriving DecidableEq, Repr

/-- § 68 Abs 1 Z 16: Nachtjagd auf Schalen- und Federwild, ausgenommen Schwarzwild, Auer-, Birk- und Rackelhahnen, Wildgänse, Wildenten
    und Waldschnepfen. `untergang`, `aufgang`: Minuten seit Sonnenuntergang und bis Sonnenaufgang; genau 60 offen. `none` vor 2025.
    @key 20000013/p68/abs1/z16 -/
def nachtjagdVerboten (d : Datum) (w : Nachtwild) (untergang aufgang : Nat) : Option Wertung :=
  let ueberStunde (m : Nat) : Wertung := if 60 < m then ja else if m < 60 then nein else offen
  if ¬ giltAb68 d then none
  else some <|
    match w with
    | .schalenwild | .federwild => (ueberStunde untergang).und (ueberStunde aufgang)
    | _ => nein

/-- § 68 Abs 1 Z 18: Brackenjagd vom 1. Jänner bis 30. September. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z18 -/
def brackenjagdVerboten (d : Datum) : Option Bool :=
  if ¬ giltAb68 d then none else some (decide (d.monat ≤ 9))

/-- § 68 Abs 1 Z 21: Treiber unter 14 Jahren (ab dem 14. Geburtstag nicht mehr unter 14). `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z21 -/
def treiberVerboten (d geburt : Datum) : Option Bool :=
  if ¬ giltAb68 d then none else some (Datum.lt d (Datum.plusJahre geburt 14))

/-- § 68 Abs 1 Z 22: Aussetzen innerhalb von vier Wochen vor Beginn der Jagdzeit (`beginn`). Genau 28 Tage vorher offen. `none` vor
    dem 18. März 2025.
    @key 20000013/p68/abs1/z22 -/
def aussetzenVerboten (d beginn : Datum) : Option Wertung :=
  if ¬ giltAb68 d then none
  else some <|
    if ¬ Datum.lt d beginn then nein
    else if Datum.plusTage d 28 = beginn then offen
    else Wertung.ofBool (Datum.lt beginn (Datum.plusTage d 28))

/-- § 68 Abs 1 Z 23: Ansitzeinrichtung in der 100-m-Zone an der Jagdgebietsgrenze ohne schriftliche Zustimmung des Nachbarn.
    `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z23 -/
def ansitzVerboten (d : Datum) (meterZurGrenze : Nat) (schriftlicheZustimmung : Bool) : Option Bool :=
  if ¬ giltAb68 d then none else some (decide (meterZurGrenze ≤ 100) && !schriftlicheZustimmung)

/-- Ein Hochsitz; Flächen in Quadratzentimetern, Längen in Zentimetern. -/
structure Hochsitz where
  /-- wenigstens an einer Seite mindestens zur Hälfte offen. -/
  halbOffen : Bool
  flaecheCm2 : Nat
  /-- Längsseite bei rechteckiger Form. -/
  langseiteCm : Option Nat
  beheizbar : Bool

/-- § 68 Abs 1 Z 24: Fällt der Hochsitz unter die Bauvorschrift? Der Satz reiht „nicht halb offen“ (lit a), „oder“ größer als 2 m²
    oder Längsseite über 1,60 m (lit b), „und“ beheizbar (lit c). Zwei Lesarten: drei selbständige Merkmale, oder lit c zusätzlich zu a
    oder b. Wo beide übereinstimmen, `ja` bzw. `nein`, sonst `offen`. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs1/z24 -/
def hochsitzVerstoss (d : Datum) (h : Hochsitz) : Option Wertung :=
  if ¬ giltAb68 d then none
  else
    let ab_ := !h.halbOffen || decide (20000 < h.flaecheCm2) || (match h.langseiteCm with | some l => decide (160 < l) | none => false)
    some (if ab_ && h.beheizbar then ja else if ab_ || h.beheizbar then offen else nein)

/-- § 98 Abs 1 Z 1 mit VwGH 2004/03/0182: Strafbarkeit eines Verstoßes gegen Z 24. Mit nicht befolgtem Bescheid ja; ohne ihn offen;
    ohne Verstoß nein. `none` vor dem 18. März 2025.
    @key 20000013/p68/abs7 -/
def hochsitzStrafbar (d : Datum) (h : Hochsitz) (bescheidNichtBefolgt : Bool) : Option Wertung :=
  (hochsitzVerstoss d h).map (fun v => v.und (if bescheidNichtBefolgt then ja else offen))

/-- § 68 Abs 1 Z 26: Schüsse, deren Geschossflugbahn zum Ziel auch über fremdes Jagdgebiet verläuft. `none` vor 2025.
    @key 20000013/p68/abs1/z26 -/
def flugbahnVerboten (d : Datum) (ueberFremdesGebiet : Bool) : Option Bool :=
  if ¬ giltAb68 d then none else some ueberFremdesGebiet

/-! ## Sätze -/

theorem schrot_grenze :
    schussVerboten ⟨2026, 1, 1⟩ .schrot true false false = some true ∧ schussVerboten ⟨2026, 1, 1⟩ .schrot true true true = some false ∧
    schussVerboten ⟨2026, 1, 1⟩ .schrot true true false = some true ∧ schussVerboten ⟨2026, 1, 1⟩ .schrot false false false = some false ∧
    schussVerboten ⟨2026, 1, 1⟩ .postenBleiBolzenPfeil false true true = some true ∧
    schussVerboten ⟨2026, 1, 1⟩ .kugel true false false = some false ∧ halbautomatVerboten ⟨2026, 1, 1⟩ 2 = some false ∧
    halbautomatVerboten ⟨2026, 1, 1⟩ 3 = some true ∧ patroneVerboten ⟨2026, 1, 1⟩ true offen = some offen ∧
    patroneVerboten ⟨2026, 1, 1⟩ false nein = some nein := by decide

theorem hochsitz_grenzen :
    hochsitzVerstoss ⟨2026, 1, 1⟩ ⟨true, 20000, some 160, false⟩ = some nein ∧
    hochsitzVerstoss ⟨2026, 1, 1⟩ ⟨true, 20001, none, false⟩ = some offen ∧
    hochsitzVerstoss ⟨2026, 1, 1⟩ ⟨true, 16000, some 161, true⟩ = some ja ∧
    hochsitzVerstoss ⟨2026, 1, 1⟩ ⟨false, 100, none, true⟩ = some ja ∧
    hochsitzVerstoss ⟨2026, 1, 1⟩ ⟨true, 100, none, true⟩ = some offen := by decide

theorem hochsitz_ohne_bescheid_offen :
    hochsitzStrafbar ⟨2026, 1, 1⟩ ⟨false, 30000, none, true⟩ false = some offen ∧
    hochsitzStrafbar ⟨2026, 1, 1⟩ ⟨false, 30000, none, true⟩ true = some ja ∧
    hochsitzStrafbar ⟨2026, 1, 1⟩ ⟨true, 10000, none, false⟩ false = some nein := by decide

theorem waffen_beispiele :
    waffeVerboten ⟨2026, 1, 1⟩ (.faustfeuer true) = some nein ∧ waffeVerboten ⟨2026, 1, 1⟩ (.faustfeuer false) = some ja ∧
    waffeVerboten ⟨2026, 1, 1⟩ .zerlegbar = some ja ∧ waffeVerboten ⟨2026, 1, 1⟩ (.sonstige true true) = some nein ∧
    waffeVerboten ⟨2026, 1, 1⟩ (.sonstige true false) = some offen ∧
    waffeVerboten ⟨2026, 1, 1⟩ (.sonstige false false) = some ja ∧ waffeVerboten ⟨2025, 3, 17⟩ .getarnt = none := by decide

theorem lappjagd_elterntiere_licht :
    lappjagdVerboten ⟨2026, 1, 1⟩ 300 = some true ∧ lappjagdVerboten ⟨2026, 1, 1⟩ 301 = some false ∧
    elterntierVerboten ⟨2026, 1, 1⟩ true true false = some true ∧ elterntierVerboten ⟨2026, 1, 1⟩ true true true = some false ∧
    elterntierVerboten ⟨2026, 1, 1⟩ true false false = some false ∧ lichtquelleVerboten ⟨2026, 1, 1⟩ false = some ja ∧
    lichtquelleVerboten ⟨2026, 1, 1⟩ true = some offen := by decide

theorem mittel_beispiele :
    mittelVerboten ⟨2026, 1, 1⟩ (.drohne true) = some false ∧ mittelVerboten ⟨2026, 1, 1⟩ (.drohne false) = some true ∧
    mittelVerboten ⟨2026, 1, 1⟩ (.betaeubung true) = some false ∧ mittelVerboten ⟨2026, 1, 1⟩ .abklingeln = some true := by decide

theorem abzugeisen_beispiele :
    abzugeisenDauerZulaessig ⟨2026, 1, 1⟩ 5 = some true ∧ abzugeisenDauerZulaessig ⟨2026, 1, 1⟩ 6 = some false ∧
    abzugeisenWiderruf ⟨2026, 1, 1⟩ false false false = some false ∧ abzugeisenWiderruf ⟨2026, 1, 1⟩ false true false = some true ∧
    giltFuerJedermann 22 false = true ∧ giltFuerJedermann 21 true = false ∧ giltFuerJedermann 24 true = true ∧
    giltFuerJedermann 24 false = false := by decide

theorem umkreis_und_zone :
    fuetterungVerboten ⟨2026, 1, 1⟩ true true false false 200 = some true ∧ fuetterungVerboten ⟨2026, 1, 1⟩ true true false false 201 = some false ∧
    fuetterungVerboten ⟨2026, 1, 1⟩ true true true false 400 = some true ∧ fuetterungVerboten ⟨2026, 1, 1⟩ false false true false 401 = some false ∧
    fuetterungVerboten ⟨2026, 1, 1⟩ true true true true 10 = some false ∧ fuetterungVerboten ⟨2026, 1, 1⟩ false true false false 10 = some false ∧
    ansitzVerboten ⟨2026, 1, 1⟩ 100 false = some true ∧ ansitzVerboten ⟨2026, 1, 1⟩ 101 false = some false ∧
    ansitzVerboten ⟨2026, 1, 1⟩ 5 true = some false ∧ flugbahnVerboten ⟨2026, 1, 1⟩ true = some true ∧
    schussAusFahrzeugVerboten ⟨2026, 1, 1⟩ false = some false := by decide

theorem nacht_beispiele :
    nachtjagdVerboten ⟨2026, 1, 1⟩ .schalenwild 61 61 = some ja ∧ nachtjagdVerboten ⟨2026, 1, 1⟩ .schalenwild 59 61 = some nein ∧
    nachtjagdVerboten ⟨2026, 1, 1⟩ .federwild 61 60 = some offen ∧ nachtjagdVerboten ⟨2026, 1, 1⟩ .waldschnepfe 300 300 = some nein ∧
    nachtjagdVerboten ⟨2026, 1, 1⟩ .gansOderEnte 300 300 = some nein ∧ nachtzielhilfeVerboten ⟨2026, 1, 1⟩ true false false false = some false ∧
    nachtzielhilfeVerboten ⟨2026, 1, 1⟩ false true true true = some false ∧
    nachtzielhilfeVerboten ⟨2026, 1, 1⟩ false true true false = some true := by decide

theorem jahreszeit_und_alter :
    brackenjagdVerboten ⟨2026, 9, 30⟩ = some true ∧ brackenjagdVerboten ⟨2026, 10, 1⟩ = some false ∧
    brackenjagdVerboten ⟨2026, 1, 1⟩ = some true ∧ treiberVerboten ⟨2026, 10, 31⟩ ⟨2012, 11, 1⟩ = some true ∧
    treiberVerboten ⟨2026, 11, 1⟩ ⟨2012, 11, 1⟩ = some false := by decide +kernel

theorem aussetzen_grenze :
    aussetzenVerboten ⟨2026, 7, 4⟩ ⟨2026, 8, 1⟩ = some offen ∧ aussetzenVerboten ⟨2026, 7, 5⟩ ⟨2026, 8, 1⟩ = some ja ∧
    aussetzenVerboten ⟨2026, 7, 3⟩ ⟨2026, 8, 1⟩ = some nein ∧ aussetzenVerboten ⟨2026, 8, 1⟩ ⟨2026, 8, 1⟩ = some nein := by
  decide +kernel

end AustrianLawLean.KtnJG.Verbote
