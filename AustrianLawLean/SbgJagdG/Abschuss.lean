import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Jagdgesetz 1993: Schonzeiten, Abschussplan, Abschussmeldung, Strafen und Verfall (§§ 5, 54, 56, 58a, 59 bis 64, 158, 159)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 27. Dezember 2026. Jagdgesetz 1993, Gesetzesnummer 10000930.
Dokumentnummern: § 5 (`LSB12008330`), § 54 (`LSB40029473`), § 56 (`LSB40004072`), § 58a (`LSB40028135`), § 59 (`LSB40028885`), § 60 (`LSB40030150`), § 61 (`LSB40023019`),
§ 62 (`LSB12010643`), § 63 (`LSB40019253`), § 64 (`LSB40030151`, in Kraft bis 31. Dezember 2026; ab 1. Jänner 2027 `LSB40032150`),
§ 158 (`LSB40028148`), § 159 (`LSB40016941`).

LGBl. Nr. 131/2026: die neue Fassung des § 64 Abs 1a (Jährlinge) ist die unten genannte ab 1. Jänner 2027; § 147 Abs 2
(Beurteilungskommission) und § 164 Abs 7 (Inkrafttreten) ändern kein Ergebnis dieses Moduls.

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 5 (Auszug):** „Das Jagdjahr entspricht dem Kalenderjahr.“
* **§ 54 Abs 1 (Auszug):** „Während der Schonzeiten (einschließlich der Anfangs- und Schlußtage) dürfen diese Wildarten außer in den
  Fällen der §§ 56, 61 Abs. 3 lit. b, 90 Abs. 1 und 2, 104b, 104c und 152 Abs. 2 weder verfolgt noch gefangen noch erlegt werden.“
* **§ 56 Abs 1 (Auszug):** „Wild, das infolge einer Verletzung an großen Qualen leidet, seuchenverdächtig oder augenscheinlich krank ist,
  ist auch während der Schonzeit zu erlegen.“
* **§ 56 Abs 1 (Meldung):** „Die Erlegung ist unverzüglich unter Angabe der näheren Umstände dem Hegemeister und bei Seuchenverdacht
  (§ 74 Abs. 1) auch der Jagdbehörde zu melden.“
* **§ 59 Abs 1 (Auszug):** „Der Abschuss des Rot- und Gamswildes außerhalb von Freizonen und der Abschuss des Stein- und Rehwildes darf nur
  im Rahmen eines Abschussplanes erfolgen.“
* **§ 60 Abs 4a (Auszug):** „Bei der Abschussplanung des Rot- und Gamswildes ist von dem gemäß Abs 1 festgesetzten Mindestabschuss
  auszugehen. Dieser darf um höchstens 5 % unterschritten werden.“
* **§ 61 Abs 4 (Auszug):** „Die Erlegung seuchenkranken oder seuchenverdächtigen, kranken oder verletzten Wildes wird auf den
  Abschußplan angerechnet, wenn - ausgenommen bei Gamswild - eine tierärztliche Bestätigung vorgelegt wird.“
* **§ 62:** „Jede Überschreitung der im Abschußplan festgelegten Höchstabschüsse (§ 60) ist untersagt.“
* **§ 64 (Auszug):** „dem Hegemeister innerhalb von fünf Tagen schriftlich“
* **§ 158 Abs 1 (Auszug):** „grob fahrlässig oder vorsätzlich den für sein Jagdgebiet festgelegten Mindestabschuss nicht innerhalb der
  Schusszeit erfüllt;“
* **§ 159 Abs 1 (Auszug):** „Bei Übertretungen des § 54 ist der Verfall der durch die strafbare Handlung erbeuteten Trophäe auszusprechen;
  bei Übertretung der §§ 61 bis 64 kann diese Strafe verhängt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Jede Funktion, die einen Tag entgegennimmt, antwortet nur ab dem Beginn der gelesenen Fassung: § 54 ab 1. August 2025, § 56 ab 1. Juli 2002, § 59 ab
1. Jänner 2025, § 60 ab 1. Jänner 2026, § 61 ab 16. Oktober 2019, § 62 ab 1. Jänner 1996, § 63 ab 1. März 2017, § 64 ab 1. Jänner 2026,
§ 158 ab 4. Mai 2024, § 159 ab 1. März 2015. Für frühere Tage geben sie `none`. § 64 ändert sich mit 1. Jänner 2027: Die dann geltende Fassung (gelesen in der
Gesamtfassung vom 1. Jänner 2027) verlangt die Grünvorlage auch bei Jährlingen; `gruenvorlageNoetig` unterscheidet danach. Die
früheren Fassungen der §§ 54, 60, 64 und 158 (Stichtage 15. Oktober 2019 und 3. Mai 2024) hatten andere Wildarten, Meldepflichten und
Mindestabschusstatbestände; sie sind nicht modelliert. Die §§ 161 bis 164 (Inkrafttreten und Übergang) wurden gelesen; keine Regel dort ändert ein
Ergebnis (nach § 163 gilt die Wildfallen-Verordnung 1996 als Verordnung nach § 72a Abs 5, die nicht modelliert ist).

## Rechtsprechung

Abgefragt am 27. 12. 2026 (VwGH, Rechtssätze, Normen „JagdG Slbg 1993 §61“: 6 Treffer, „§158“: 18 Treffer, „§54“: 0 Treffer).
* **VwGH Ra 2019/03/0153** (12. 5. 2020, ECLI:AT:VWGH:2020:RA2019030153.L01): Ein Verschulden an der Nichterfüllung des
  Abschussplans ist nicht gegeben, wenn die Erfüllung objektiv unmöglich ist. Ergangen zu einer früheren Fassung des § 158.
* **VwGH Ra 2025/03/0046** (11. 8. 2026, ECLI:AT:VWGH:2026:RA2025030046.L03): Derselbe Satz, im RIS auch zu § 158 Abs 1 Z 8a geführt
  (`mindestStrafbar`, Feld `unmoeglich`). Für die Z 8 (drei Jahre) wendet das Modell ihn ebenso an (**Analogie**).
* **VwGH Ra 2021/03/0015** (17. 5. 2021, ECLI:AT:VWGH:2021:RA2021030015.L01): Dass ein höherer (aber nicht der ganze) Mindestabschuss
  möglich gewesen wäre, reicht nicht. Ebenfalls zur früheren Fassung; `unmoeglich` meint die volle Erfüllung.
* **VwGH Ra 2018/03/0133** (20. 2. 2019, ECLI:AT:VWGH:2019:RA2018030133.L02): Die Nichterfüllung des Mindestabschusses fällt nicht unter den
  Auffangtatbestand („sonst den §§ 59 bis 62“). Ergangen zur früheren Fassung, in der dieser als Z 8d stand; heute ist es die Z 8c. Das
  Modell überträgt den Satz (**Lesart**); die Gegenlesart steht in `mindestStrafbarMitAuffang`, den Unterschied zeigt
  `auffangtatbestand_unterschied`.
* **VwGH Ra 2015/03/0008** (24. 3. 2015, ECLI:AT:VWGH:2015:RA2015030008.L01): Augenscheinlich krankes Wild: Die Pflicht zum
  Erlegen rechtfertigt auch das Überschreiten des Höchstabschusses; die verletzte Meldepflicht ist eigens strafbar (ECLI:AT:VWGH:2015:RA2015030008.L03). Die Prüfung eines Irrtums über die
  Krankheit (ex ante) ist nicht modelliert.
* **VwGH Ra 2025/03/0105** (3. 9. 2026, ECLI:AT:VWGH:2026:RA2025030105.L03): Hat der Jagdinhaber bei der Besprechung zugestimmt oder
  nicht binnen einer Woche Einwände erhoben, wird sein Einvernehmen unwiderleglich angenommen (`einvernehmen`). Die Niederschrift darf an
  den bestellten Jagdleiter gehen (ECLI:AT:VWGH:2026:RA2025030105.L01); die Zustellung selbst ist nicht modelliert.

## Befunde

* **Leicht fahrlässig nur beim Rotwild (`leicht_nur_rotwild`):** Ein verfehlter Mindestabschuss anderer Arten ist bei leichter Fahrlässigkeit
  nicht strafbar (soweit nur die Nichterfüllung in Rede steht und der Auffangtatbestand sie nicht erfasst, siehe Rechtsprechung); beim Rotwild erst über drei Jahre und wenn auch die Wildregion um mehr als 5 % zurückliegt.
* **Unmöglichkeit schließt aus (`unmoeglich_nie_strafbar`):** War die Erfüllung objektiv unmöglich, ist nichts strafbar.
* **Fünf Prozent (`fuenf_prozent_grenze_sbg`):** Der Plan des Bezirksjägermeisters darf den verordneten Mindestabschuss bei 100 Stück auf 95 senken,
  nicht auf 94.

## Nicht modelliert

* Ein Verfall nach § 159 setzt eine Bestrafung voraus; das Verfahren ist nicht modelliert.
* §§ 57, 58 (Wildräume und Zonen), der Inhalt der Verordnungen nach § 58a (nur `imMassnahmengebiet`), § 65 ff. (Wildfütterung); die Festsetzung der Schonzeiten selbst (Verordnung), § 55
  (Verlängerung und Verkürzung).
* Ausnahmen vom Schonzeitschutz (§§ 61 Abs 3 lit b, 90 Abs 1 und 2, 104b, 104c, 152 Abs 2): als eine Eingabe `ausnahme`.
* Die übrigen Stellen der gelesenen Paragraphen sind unten mit Grund genannt.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 10000930/p60/abs4a/satz1: Inhalt des Abschussplans.
* @nicht-modelliert 10000930/p60/abs4a/satz2: Gemeinsamer Abschussplan (Befugnis der Behörde).
* @nicht-modelliert 10000930/p60/abs4a/satz5: Sinngemäße Anwendung der Zielvorgaben (Abs 2 und 3a).
* @nicht-modelliert 10000930/p54/abs4: Verordnungsermächtigung für abweichende Schonzeiten in Grenzgebieten.
* @nicht-modelliert 10000930/p56/abs2: Ausnahmebewilligung der Landesregierung im Einzelfall (Ermessen).
* @nicht-modelliert 10000930/p59/abs2: Planungsgrundsätze ohne eigene Rechtsfolge.
* @nicht-modelliert 10000930/p59/abs3: Ermächtigung für die Abschussrichtlinien.
* @nicht-modelliert 10000930/p59/abs4: Anhörungsrechte im Verordnungsverfahren.
* @nicht-modelliert 10000930/p60/abs2: Zielvorgaben für die Höhe der Abschusszahlen (Wertung der Behörde).
* @nicht-modelliert 10000930/p60/abs3: Ablauf der Abschussplanbesprechung; die Einspruchswoche steht in `einvernehmen`.
* @nicht-modelliert 10000930/p60/abs3a: Höchstabschüsse für Vogelarten werden durch Verordnung festgelegt.
* @nicht-modelliert 10000930/p60/abs4b: Ausweis nicht aufgeteilter Abschüsse im Plan, eine Darstellungsregel.
* @nicht-modelliert 10000930/p60/abs4c: Fortgelten der Pläne für Vogelarten bis zum nächsten Plan.
* @nicht-modelliert 10000930/p60/abs6: Keine aufschiebende Wirkung der Beschwerde.
* @nicht-modelliert 10000930/p5/t1/satz2: Dauer der Jagdperiode (neun Jahre), für keine Frage dieses Moduls nötig.
* @nicht-modelliert 10000930/p56/abs1/satz3: Vorlage des erlegten Stücks über Verlangen (Mitwirkungspflicht ohne eigene Frist).
* @nicht-modelliert 10000930/p56/abs1/satz4: Bestätigung über die Vorlage auf Verlangen.
* @nicht-modelliert 10000930/p60/abs5/satz1: Einleitungssatz: Befugnisse im Abschussplan, soweit erforderlich (Ermessen).
* @nicht-modelliert 10000930/p60/abs5/lita: Absehen von der Aufteilung des Mehrabschusses (Ermessen).
* @nicht-modelliert 10000930/p60/abs5/litb: Anordnung von Zwischenfristen (Ermessen).
* @nicht-modelliert 10000930/p61/abs2/lita: Inhalt eines Bescheides: Erlegen älteren männlichen Wildes erst nach anderen Stücken (Zahl im Bescheid).
* @nicht-modelliert 10000930/p61/abs2/litb/satz1: Inhalt eines Bescheides: Endzeitpunkt innerhalb der Schusszeit.
* @nicht-modelliert 10000930/p61/abs2/litb/satz2: Keine aufschiebende Wirkung der Beschwerde.
* @nicht-modelliert 10000930/p159/abs3: Waffenpolizeiliche Bestimmungen des Bundes bleiben unberührt.
* @nicht-modelliert 10000930/p61/abs3: Nachfrist und Ersatzvornahme durch die Hegegemeinschaft (Ermessen).
* @nicht-modelliert 10000930/p61/abs5: Herabsetzung des Mindestabschusses durch Bescheid (Ermessen).
* @nicht-modelliert 10000930/p63/abs1: Inhalt der Abschussliste (Aufzeichnungspflicht ohne Frist).
* @nicht-modelliert 10000930/p63/abs2: Aufbewahrungsort und Einsicht in die Liste.
* @nicht-modelliert 10000930/p63/abs4: Entfallen.
* @nicht-modelliert 10000930/p64/abs2: Vorzeigepflicht nur, wenn durch Verordnung angeordnet.
* @nicht-modelliert 10000930/p64/abs3: Prüfung der Meldungen bei der Hegeschau.
* @nicht-modelliert 10000930/p64/abs4: Entfallen.
* @nicht-modelliert 10000930/p158/abs3: Strafbarkeit des Versuchs; Versuchsbegriff des VStG nicht modelliert.
* @nicht-modelliert 10000930/p158/abs5: Entfallen.
* @nicht-modelliert 10000930/p58a/abs1: Ermächtigung zur Verordnung; ihr Inhalt ist Eingabe von `imMassnahmengebiet`.
* @nicht-modelliert 10000930/p58a/abs3: Anhörungsrechte im Verordnungsverfahren.
* @nicht-modelliert 10000930/p58a/abs4: Informationspflicht zwischen Behörden.
-/

-- Modultabelle: §§ 54, 56, 59 bis 64, 158, 159 Salzburger Jagdgesetz 1993: Schonzeiten, Abschussplan, Mindest- und Höchstabschuss, Abschussmeldung, Grünvorlage, Strafen, Verfall | `leicht_nur_rotwild`, `unmoeglich_nie_strafbar`

namespace AustrianLawLean.SbgJagdG.Abschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Gilt die Regel ab `von` am Tag `d`? -/
def giltAb (von d : Datum) : Bool := Datum.le von d

/-! ## Wildarten und Schonzeiten (§ 54) -/

/-- Die in § 54 genannten Wildarten; `sonstige` steht für jede andere Wildart des § 4. -/
inductive Wildart where
  | rot | gams | reh | stein | dam | muffel | schwarz
  | fuchs | dachs | baummarder | steinmarder | hermelin | iltis | goldschakal | wolf
  | feldhase | murmeltier
  | auerhahn | birkhahn | rackelhahn | haselhahn | fasan
  | ringeltaube | tuerkentaube
  | rabenkraehe | nebelkraehe | elster | eichelhaeher | kolkrabe
  | saatgans | graugans | stockente | tafelente | reiherente | waldschnepfe | lachmoewe | graureiher | blaesshuhn | kormoran
  | marderhund | waschbaer | wildkaninchen | bisamratte | nutria
  | sonstige
  deriving DecidableEq, Repr

/-- Art des Schonzeitschutzes. -/
inductive Schonart where
  /-- Schonzeit nach Verordnung der Landesregierung. -/
  | verordnung
  /-- Keine Schonzeit. -/
  | keine
  /-- Ganzjährige Schonzeit. -/
  | ganzjaehrig
  deriving DecidableEq, Repr

/-- § 54 Abs 1 bis 3: Schonart je Wildart, `none` vor dem 1. August 2025.
    @key 10000930/p54/abs1
    @key 10000930/p54/abs2
    @key 10000930/p54/abs3 -/
def schonart (d : Datum) (a : Wildart) : Option Schonart :=
  if ¬ giltAb ⟨2025, 8, 1⟩ d then none
  else some <|
    match a with
    | .marderhund | .waschbaer | .wildkaninchen | .bisamratte | .nutria => .keine
    | .sonstige => .ganzjaehrig
    | _ => .verordnung

/-- § 54 Abs 1 Satz 2 mit § 56 Abs 1: Ist das Verfolgen, Fangen oder Erlegen am Tag `d` ein Verstoß gegen die Schonzeit?
    `inSchonzeit` sagt, ob der Tag in der verordneten Schonzeit liegt (samt Anfangs- und Schlusstag), `ausnahme` eine der im Satz
    genannten anderen Ausnahmen (auch eine Bewilligung nach § 56 Abs 2), `notfall` die Pflicht zum Erlegen nach § 56. `none` vor dem 1. August 2025 oder wenn die Regel
    des § 56 noch nicht galt.
    @key 10000930/p54/abs1 -/
def schonzeitVerstoss (d : Datum) (a : Wildart) (inSchonzeit ausnahme notfall : Bool) : Option Bool :=
  (schonart d a).map (fun s =>
    match s with
    | .keine => false
    | .ganzjaehrig => !ausnahme && !notfall
    | .verordnung => inSchonzeit && !ausnahme && !notfall)

/-- Tatsachen über ein Stück Wild für § 56 Abs 1. -/
structure Stueck where
  /-- an großen Qualen infolge einer Verletzung leidend. -/
  qualen : Bool
  seuchenverdaechtig : Bool
  augenscheinlichKrank : Bool

/-- § 56 Abs 1 Satz 1: Muss das Stück auch in der Schonzeit erlegt werden? Die Pflicht trifft die jagdliche Ausübung; wer kein Jagdrecht
    hat, erhält daraus keines. `none` vor dem 1. Juli 2002.
    @key 10000930/p56/abs1/satz1 -/
def mussErlegen (d : Datum) (s : Stueck) : Option Bool :=
  if ¬ giltAb ⟨2002, 7, 1⟩ d then none
  else some (s.qualen || s.seuchenverdaechtig || s.augenscheinlichKrank)

/-- Wem die Erlegung nach § 56 Abs 1 Satz 2 zu melden ist. -/
inductive Meldestelle where
  | hegemeister
  | jagdbehoerde
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Satz 2: Wem ist die Erlegung unverzüglich unter Angabe der näheren Umstände zu melden? Dem Hegemeister, bei
    Seuchenverdacht (§ 74 Abs 1) auch der Jagdbehörde. `none` vor dem 1. Juli 2002.
    @key 10000930/p56/abs1/satz2 -/
def notfallMeldeStellen (d : Datum) (seuchenverdacht : Bool) : Option (List Meldestelle) :=
  if ¬ giltAb ⟨2002, 7, 1⟩ d then none
  else some (if seuchenverdacht then [.hegemeister, .jagdbehoerde] else [.hegemeister])

/-! ## Maßnahmengebiete (§ 58a) -/

/-- § 58a Abs 2: Eine Maßnahmengebietsverordnung kann von den §§ 54, 56, 58 bis 62, 64 bis 66a, 67, 70, 72, 72a, 73 und 103 abweichen. Sieht
    sie für die Frage eine Abweichung vor, gibt das Modell keine Antwort (`none`); sonst bleibt das Ergebnis der Regel. Alle Funktionen
    dieser Module setzen sonst voraus, dass keine solche Abweichung gilt.
    @key 10000930/p58a/abs2 -/
def imMassnahmengebiet {α : Type} (abweichungVorgesehen : Bool) (ergebnis : Option α) : Option α :=
  if abweichungVorgesehen then none else ergebnis

/-! ## Abschussplan (§ 59) -/

/-- Kann die Wildart eine Vogelart sein, die nicht im Anhang II der Vogelschutzrichtlinie als in Österreich jagdbar genannt ist? Die
    Vogelarten des § 54 Abs 1 Z 2 und `sonstige`. -/
def vogelMoeglich : Wildart → Bool
  | .auerhahn | .birkhahn | .rackelhahn | .haselhahn | .fasan | .ringeltaube | .tuerkentaube | .rabenkraehe | .nebelkraehe | .elster
  | .eichelhaeher | .kolkrabe | .saatgans | .graugans | .stockente | .tafelente | .reiherente | .waldschnepfe | .lachmoewe
  | .graureiher | .blaesshuhn | .kormoran | .sonstige => true
  | _ => false

/-- Weshalb eine nicht schon durch Gesetz planpflichtige Wildart dem Abschussplan unterliegen kann. Die Vogel-Variante gibt es nur für
    Wildarten, die Vogelarten sein können. -/
inductive PlanZusatz (a : Wildart) where
  | keiner
  /-- die Landesregierung hat für diese weitere Art den Plan verordnet. -/
  | verordnet
  /-- wildlebende Vogelart, die nicht im Anhang II der Vogelschutzrichtlinie als in Österreich jagdbar genannt ist. -/
  | vogelOhneAnhang2 (h : vogelMoeglich a = true)

/-- § 59 Abs 1: Unterliegt der Abschuss dem Abschussplan? Bei Rot- und Gamswild wirkt ein Zusatz nicht, weil sie nicht „weitere“ Arten
    sind (**Lesart**). `none` vor dem 1. Jänner 2025.
    @key 10000930/p59/abs1 -/
def planpflichtig (d : Datum) (a : Wildart) (freizone : Bool) (z : PlanZusatz a) : Option Bool :=
  if ¬ giltAb ⟨2025, 1, 1⟩ d then none
  else some <|
    match a with
    | .rot | .gams => !freizone
    | .stein | .reh => true
    | _ => match z with
      | .keiner => false
      | .verordnet | .vogelOhneAnhang2 _ => true

/-! ## Der Jahresabschussplan (§ 60) -/

/-- § 60 Abs 1 Satz 4: Anregungen zur Änderung müssen bis 1. Februar des Jahres einlangen. Ob das Ende an einem freien Tag rückt,
    ist offen (`rechtzeitigMitOderOhneVerschiebung`). `none` vor dem 1. Jänner 2026.
    @key 10000930/p60/abs1 -/
def anregungRechtzeitig (jahr : Nat) (eingelangt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ eingelangt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 2, 1⟩ eingelangt)

/-- § 60 Abs 1 Satz 1: Eine Mindestabschussverordnung gilt längstens drei Jahre. -/
def verordnungsDauerZulaessig (jahre : Nat) : Bool := decide (jahre ≤ 3)

/-- § 60 Abs 1 Satz 3: Erforderliche Änderungen sind bis 15. März jedes Jahres vorzunehmen. `none` vor dem 1. Jänner 2026.
    @key 10000930/p60/abs1 -/
def aenderungRechtzeitig (jahr : Nat) (vorgenommen : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ vorgenommen then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 15⟩ vorgenommen)

/-- § 60 Abs 4 Satz 4: Die Bezirksverwaltungsbehörde, auf die die Zuständigkeit übergegangen ist, hat den Jahresabschussplan bis
    15. Juni zu erlassen. `none` vor dem 1. Jänner 2026.
    @key 10000930/p60/abs4 -/
def behoerdenPlanRechtzeitig (jahr : Nat) (erlassen : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ erlassen then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 6, 15⟩ erlassen)

/-- § 60 Abs 4 Satz 3: Muss der Bezirksjägermeister mitteilen, dass das Einvernehmen bis 15. April nicht erzielt wurde?
    `einvernehmenAm = none`: (noch) nicht erzielt. Die Pflicht entsteht erst, wenn der 15. April vorbei ist (`offen`, solange das
    Ende offen ist). `none` vor dem 1. Jänner 2026.
    @key 10000930/p60/abs4 -/
def mitteilungNoetig (jahr : Nat) (stichtag : Datum) (einvernehmenAm : Option Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ stichtag then none
  else some <|
    let abgelaufen := (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 15⟩ stichtag).nicht
    match einvernehmenAm with
    | none => abgelaufen
    | some t => abgelaufen.und (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 15⟩ t).nicht

/-- § 60 Abs 4 Satz 2: Gilt das Einvernehmen mit dem Jagdinhaber nach diesem Satz als hergestellt? Zustimmung bei der Besprechung, oder
    keine Einwände binnen einer Woche ab Erhalt des Niederschriftsteils. `einwand` ist der Tag, an dem Einwände als erhoben gelten
    (`none`: keine bis zum Tag `stichtag`); **Annahme:** ob dafür der Postlauf nach § 33 Abs 3 AVG zählt, ist damit vorgegeben. Rechtzeitiger
    Einwand: `offen`, weil das Einvernehmen noch tatsächlich hergestellt werden kann; ebenso solange die Woche nicht abgelaufen ist.
    `none` vor dem 1. Jänner 2026.
    @key 10000930/p60/abs4/satz2 -/
def einvernehmen (zugestimmt : Bool) (erhalt : Datum) (einwand : Option Datum) (stichtag : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ erhalt then none
  else some <|
    if zugestimmt then ja
    else if rechtzeitigMitOderOhneVerschiebung (Datum.plusTage erhalt 7) (einwand.getD stichtag) = nein then ja else offen

/-- § 60 Abs 4a Sätze 3 und 4: Der Jahresabschussplan darf den verordneten Mindestabschuss bei Rot- und Gamswild um höchstens 5 %
    unterschreiten.
    @key 10000930/p60/abs4a/satz3-4 -/
def mindestPlanZulaessig (verordnet geplant : Nat) : Bool := decide (95 * verordnet ≤ 100 * geplant)

/-- § 60 Abs 5 lit c und § 61 Abs 2: Kann eine Anordnung nach § 61 Abs 2 ergehen? Sie ist möglich, wenn die Mindestabschuss-Erfüllung
    der Wildregion sie erfordert (`erforderlich`) und der Jagdinhaber im Vorjahr zu weniger als 90 % erfüllt hat (lit c), oder wenn nach der
    laufenden Entwicklung oder den früheren Jahren zu erwarten ist, dass der Mindestabschuss nicht voll oder nicht rechtzeitig erreicht wird
    (`prognoseNichtErreicht`, § 61 Abs 2). Ob sie dann ergeht, ist Ermessen.
    @key 10000930/p60/abs5/litc
    @key 10000930/p61/abs2/satz1 -/
def anordnungMoeglich (erforderlich : Bool) (mindestVorjahr erfuellt : Nat) (prognoseNichtErreicht : Wertung) : Wertung :=
  (Wertung.ofBool (erforderlich && decide (100 * erfuellt < 90 * mindestVorjahr))).oder prognoseNichtErreicht

/-! ## Erfüllung und Anrechnung (§§ 61 bis 63) -/

/-- Wie ein Stück aus dem Bestand ausgeschieden ist. -/
inductive Abgang where
  /-- gefangen; `verbracht`: außerhalb des Jagdgebietes verbracht. -/
  | gefangen (verbracht : Bool)
  /-- seuchenkrank, seuchenverdächtig, krank oder verletzt erlegt. -/
  | krankErlegt (gamswild bestaetigt : Bool)
  /-- von Braunbär, Wolf, Luchs oder Goldschakal gerissen; `c1c2`: eindeutiger Nachweis oder bestätigter Hinweis. -/
  | gerissen (c1c2 : Bool)

/-- § 61 Abs 4: Wird das Stück auf den Abschussplan angerechnet? Der Absatz nennt, wann angerechnet wird; ist die Bedingung nicht
    erfüllt, sagt er nicht ausdrücklich das Gegenteil, daher `offen`. **Lesart:** „ausgenommen bei Gamswild“ nimmt bei Gamswild
    nur das Erfordernis der tierärztlichen Bestätigung aus. `none` vor dem 16. Oktober 2019.
    @key 10000930/p61/abs4 -/
def angerechnet (d : Datum) : Abgang → Option Wertung
  | a =>
    if ¬ giltAb ⟨2019, 10, 16⟩ d then none
    else some <|
      match a with
      | .gefangen verbracht => if verbracht then ja else offen
      | .krankErlegt gams bestaetigt => if gams || bestaetigt then ja else offen
      | .gerissen nachweis => if nachweis then ja else offen

/-- § 61 Abs 1: Ist bis zum 15. April kein neuer Jahresabschussplan erlassen, dürfen Abschüsse im Ausmaß der Mindestabschüsse
    des letztgültigen Plans vorgenommen werden. `d`: ein Tag im Kalenderjahr des Plans. **Annahme:** auch an diesem Tag ist noch kein neuer
    Plan erlassen; danach gilt der neue. `none`, solange der 15. April nicht
    vorbei ist, wenn der Plan rechtzeitig erlassen ist, und vor dem 16. Oktober 2019.
    @key 10000930/p61/abs1 -/
def freiOhnePlan (d : Datum) (planBis15April : Bool) (letzterMindest : Nat) : Option Nat :=
  if ¬ giltAb ⟨2019, 10, 16⟩ d ∨ planBis15April ∨ rechtzeitigMitOderOhneVerschiebung ⟨d.jahr, 4, 15⟩ d ≠ nein then none
  else some letzterMindest

/-- § 62 Satz 1: Ist der Höchstabschuss überschritten? Das Erlegen augenscheinlich kranken Wildes kann das rechtfertigen (VwGH
    Ra 2015/03/0008); hier wird nur gezählt. `none` vor dem 1. Jänner 1996.
    @key 10000930/p62/t1 -/
def hoechstUeberschritten (d : Datum) (hoechst ist : Nat) : Option Bool :=
  if ¬ giltAb ⟨1996, 1, 1⟩ d then none else some (decide (hoechst < ist))

/-- § 63 Abs 3: Für Wildarten ohne Abschussplanung ist eine Ausfertigung der Abschussliste bis 15. Jänner des Folgejahres der
    Salzburger Jägerschaft vorzulegen. `jahr` ist das Jagdjahr, nach § 5 das Kalenderjahr. `none` vor dem 1. März 2017.
    @key 10000930/p5/t1/satz1
    @key 10000930/p63/abs3 -/
def listeRechtzeitig (jahr : Nat) (vorgelegt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2017, 3, 1⟩ vorgelegt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 1, 15⟩ vorgelegt)

/-! ## Abschussmeldung und Grünvorlage (§ 64) -/

/-- Schalenwild nach § 54 Abs 1 Z 1 lit a. Elch und Sikawild (§ 4) fallen unter `sonstige`. -/
def istSchalenwild : Wildart → Bool
  | .rot | .gams | .reh | .stein | .dam | .muffel | .schwarz => true
  | _ => false

/-- § 64 Abs 1 Satz 1: Muss das dem Hegemeister gemeldet werden? `fallwild`: verendet aufgefundenes Stück (nur Schalenwild; bei
    `sonstige` offen, weil Elch und Sikawild darunter fallen). Sonst: planpflichtiger Abschuss (`planpflichtig` aus `freizone` und
    `zusatz`), Schwarzwild, Muffelwild oder Goldschakal. `none` vor dem 1. Jänner 2026.
    @key 10000930/p64/abs1 -/
def meldepflichtig (d : Datum) (a : Wildart) (freizone : Bool) (zusatz : PlanZusatz a) (fallwild : Bool) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ d then none
  else if fallwild then some (if istSchalenwild a then ja else if a = .sonstige then offen else nein)
  else (planpflichtig d a freizone zusatz).map fun plan =>
    Wertung.ofBool (plan || a = .schwarz || a = .muffel || a = .goldschakal)

/-- § 64 Abs 1: Meldung binnen fünf Tagen. Ob das Ende an einem freien Tag rückt, ist offen. `none` vor dem 1. Jänner 2026 und
    für eine Meldung, die vor der Erlegung liegt.
    @key 10000930/p64/abs1 -/
def meldungRechtzeitig (erlegt gemeldet : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ erlegt ∨ Datum.lt gemeldet erlegt then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage erlegt 5) gemeldet)

/-- Rotwild im Sinne des § 64 Abs 1a. -/
inductive RotStueck where
  | tier | kalb
  /-- einjähriger Rothirsch. -/
  | jaehrling
  /-- Hirsch ab zwei Jahren. -/
  | hirsch
  deriving DecidableEq, Repr

/-- § 64 Abs 1a: Ist die Grünvorlage (ganzes Stück, binnen fünf Tagen) nötig? Ab 1. Jänner 2027 auch bei Jährlingen. `kernOderRand`: in einer
    Rotwildkern- oder -randzone; `entbunden`: Entbindung durch den Bezirksjägermeister; `app`: Meldung über die Applikation der
    Jägerschaft, mit Tag. Keine Vorlage, wenn die App-Meldung binnen fünf Tagen erfolgte (`offen`, wenn das Ende offen ist).
    `none` vor dem 1. Jänner 2026 und bei einer App-Meldung vor der Erlegung.
    @key 10000930/p64/abs1a -/
def gruenvorlageNoetig (erlegt : Datum) (s : RotStueck) (kernOderRand entbunden : Bool) (app : Option Datum) : Option Wertung :=
  if ¬ giltAb ⟨2026, 1, 1⟩ erlegt ∨ app.any (fun t => Datum.lt t erlegt) then none
  else some <|
    let erfasst := match s with
      | .tier | .kalb => true
      | .jaehrling => giltAb ⟨2027, 1, 1⟩ erlegt
      | .hirsch => false
    if !erfasst || !kernOderRand || entbunden then nein
    else match app with
      | none => ja
      | some t => (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage erlegt 5) t).nicht

/-! ## Strafen (§ 158) -/

/-- Übertretungen dieses Pakets. -/
inductive Verstoss where
  | schonzeit
  | hoechstabschuss
  | sonstAbschussplan
  | abschussliste
  | abschusskontrolle
  | mindestabschuss
  /-- Meldung nach § 56 Abs 1 nicht erstattet. -/
  | notfallMeldung
  /-- § 70, § 71, §§ 72 und 72a (Z 17 bis 19). -/
  | weidverbot
  | treibjagd
  | fallen
  deriving DecidableEq, Repr

/-- § 158 Abs 1 und 2: Höchste Geldstrafe in Euro (Abs 1: bis 10 000, Abs 2: bis 3 000). `none` vor dem 4. Mai 2024.
    @key 10000930/p158/abs1
    @key 10000930/p158/abs2 -/
def hoechststrafeEuro (d : Datum) : Verstoss → Option Nat
  | v =>
    if ¬ giltAb ⟨2024, 5, 4⟩ d then none
    else some (if v = .notfallMeldung then 3000 else 10000)

/-- § 158 Abs 2 Satz 2: Höchste Ersatzfreiheitsstrafe in Tagen (eine Woche), nur für die Fälle des Abs 2. `none` vor dem 4. Mai 2024
    oder wenn der Satz nicht gilt.
    @key 10000930/p158/abs2 -/
def ersatzfreiheitsTage (d : Datum) (v : Verstoss) : Option Nat :=
  if ¬ giltAb ⟨2024, 5, 4⟩ d ∨ v ≠ .notfallMeldung then none else some 7

/-- Verschulden am nicht erfüllten Mindestabschuss. -/
inductive Verschulden where
  | keines | leicht | grob | vorsatz
  deriving DecidableEq, Repr

/-- Abschüsse eines Jagdjahres gegen den festgelegten Mindestabschuss. -/
structure Jahr where
  soll : Nat
  ist : Nat

/-- Drei aufeinanderfolgende Jahre beim Rotwild und die Wildregion im letzten Jahr. -/
structure DreiJahre where
  erstes : Jahr
  zweites : Jahr
  drittes : Jahr
  /-- Wildregion nur im dritten Jahr. -/
  region : Jahr
  /-- Wildregion über alle drei Jahre zusammen. -/
  regionDreiJahre : Jahr

/-- Ist die Wildregion um mehr als 5 % unter ihrem Mindestabschuss? -/
def regionVerfehlt (j : Jahr) : Bool := decide (100 * j.ist < 95 * j.soll)

/-- § 158 Abs 1 Z 8: Summe der drei Jahre nicht erfüllt und die Wildregion um mehr als 5 % unter ihrem Mindestabschuss. Ob die
    Region im dritten Jahr oder über alle drei Jahre gemeint ist, sagt der Satz nicht eindeutig: stimmen beide Lesarten nicht
    überein, `offen`. -/
def dreiJahreVerfehlt (z : DreiJahre) : Wertung :=
  if ¬ z.erstes.ist + z.zweites.ist + z.drittes.ist < z.erstes.soll + z.zweites.soll + z.drittes.soll then nein
  else if regionVerfehlt z.region && regionVerfehlt z.regionDreiJahre then ja
  else if regionVerfehlt z.region || regionVerfehlt z.regionDreiJahre then offen else nein

/-- § 158 Abs 1 Z 8 und 8a: Ist der verfehlte Mindestabschuss strafbar? Z 8a: grob fahrlässig oder vorsätzlich in der Schusszeit
    verfehlt (`saison`); Z 8: leicht fahrlässig nur beim Rotwild über drei Jahre (`drei = none`: nicht angegeben, dann `offen`).
    `unmoeglich`: die volle Erfüllung war objektiv unmöglich (dann ohne Verschulden, VwGH Ra 2019/03/0153). **Lesart:** Der
    Auffangtatbestand Z 8c erfasst die Nichterfüllung nicht (VwGH Ra 2018/03/0133 zur früheren Z 8d; Gegenlesart:
    `mindestStrafbarMitAuffang`). `none` vor dem 4. Mai 2024.
    @key 10000930/p158/abs1 -/
def mindestStrafbar (d : Datum) (v : Verschulden) (rotwild : Bool) (saison : Jahr) (drei : Option DreiJahre) (unmoeglich : Wertung) :
    Option Wertung :=
  if ¬ giltAb ⟨2024, 5, 4⟩ d then none
  else some <|
    let tatbestand : Wertung := match v with
      | .keines => nein
      | .grob | .vorsatz => Wertung.ofBool (decide (saison.ist < saison.soll))
      | .leicht => if rotwild then (match drei with | some z => dreiJahreVerfehlt z | none => offen) else nein
    tatbestand.und unmoeglich.nicht

/-- Gegenlesart zu `mindestStrafbar`: Fiele die Nichterfüllung des Mindestabschusses (§ 61 Abs 1) unter den Auffangtatbestand des § 158
    Abs 1 Z 8c, genügte bei jeder Wildart leichte Fahrlässigkeit. `none` vor dem 4. Mai 2024. -/
def mindestStrafbarMitAuffang (d : Datum) (v : Verschulden) (saison : Jahr) (unmoeglich : Wertung) : Option Wertung :=
  if ¬ giltAb ⟨2024, 5, 4⟩ d then none
  else some ((Wertung.ofBool (v != .keines && decide (saison.ist < saison.soll))).und unmoeglich.nicht)

/-- § 158 Abs 4: Der Jagdinhaber ist neben dem Jagdleiter strafbar, wenn er die Übertretung wissentlich duldet oder bei der
    Auswahl des Jagdleiters die Sorgfalt fehlen ließ.
    @key 10000930/p158/abs4 -/
def jagdinhaberMitstrafbar (geduldet auswahlMangel : Bool) : Bool := geduldet || auswahlMangel

/-! ## Verfall und Einziehung (§ 159) -/

/-- Übertretungen, für die § 159 Abs 1 den Verfall nennt. -/
inductive VerfallTat where
  | schonzeit54
  | abschuss61bis64
  | waffen70abs3ab
  | fangvorrichtung72oder72a
  | wild101abs1
  | greifvoegel103
  deriving DecidableEq, Repr

inductive Verfallgegenstand where
  | waffenUndGeraete
  | trophaee
  | greifvoegelOderEulen
  deriving DecidableEq, Repr

structure Verfall where
  /-- ‚ist auszusprechen‘ (zwingend) oder ‚kann‘. -/
  zwingend : Bool
  gegenstand : Verfallgegenstand
  deriving DecidableEq, Repr

/-- § 159 Abs 1: Verfall nach der Übertretung. Bei § 54 ist der Verfall der erbeuteten Trophäe auszusprechen, bei §§ 61 bis 64 kann er
    verhängt werden; Waffen und Geräte (samt Zubehör) können verfallen, Greifvögel und Eulen bei § 103 müssen. `none` vor dem 1. März 2015.
    @key 10000930/p159/abs1/satz1
    @key 10000930/p159/abs1/satz2
    @key 10000930/p159/abs1/satz3 -/
def verfall (d : Datum) : VerfallTat → Option Verfall
  | t =>
    if ¬ giltAb ⟨2015, 3, 1⟩ d then none
    else some <|
      match t with
      | .schonzeit54 => ⟨true, .trophaee⟩
      | .abschuss61bis64 => ⟨false, .trophaee⟩
      | .waffen70abs3ab | .fangvorrichtung72oder72a | .wild101abs1 => ⟨false, .waffenUndGeraete⟩
      | .greifvoegel103 => ⟨true, .greifvoegelOderEulen⟩

/-- § 159 Abs 2: Muss die Jagdbehörde einziehen? Nur Gegenstände, die nach ihrer Beschaffenheit nur zu strafbaren Handlungen bestimmt
    sind (etwa verbotene Fanggeräte), und nur, wenn die Inhaberin oder der Inhaber keine Gewähr gegen solche Verwendung bietet. `none` vor
    dem 1. März 2015.
    @key 10000930/p159/abs2 -/
def einziehungNoetig (d : Datum) (nurStrafbarVerwendbar keineGewaehr : Wertung) : Option Wertung :=
  if ¬ giltAb ⟨2015, 3, 1⟩ d then none else some (nurStrafbarVerwendbar.und keineGewaehr)

/-! ## Sätze -/

theorem leicht_nur_rotwild (d : Datum) (s : Jahr) (drei : Option DreiJahre) (u : Wertung) (h : giltAb ⟨2024, 5, 4⟩ d = true) :
    mindestStrafbar d .leicht false s drei u = some nein := by
  cases u <;> simp [mindestStrafbar, h, Wertung.und, Wertung.nicht]

theorem unmoeglich_nie_strafbar (d : Datum) (v : Verschulden) (r : Bool) (s : Jahr) (drei : Option DreiJahre)
    (h : giltAb ⟨2024, 5, 4⟩ d = true) : mindestStrafbar d v r s drei ja = some nein := by
  have hn : ∀ a : Wertung, a.und nein = nein := by intro a; cases a <;> rfl
  simp [mindestStrafbar, h, Wertung.nicht, hn]

/-- Ein Reh zu wenig, leicht fahrlässig: nach dem Modell nicht strafbar, nach der Gegenlesart schon. Bei grober Fahrlässigkeit und ohne
    Verschulden stimmen beide überein. -/
theorem auffangtatbestand_unterschied :
    mindestStrafbar ⟨2026, 12, 31⟩ .leicht false ⟨10, 9⟩ none nein = some nein ∧
    mindestStrafbarMitAuffang ⟨2026, 12, 31⟩ .leicht ⟨10, 9⟩ nein = some ja ∧
    mindestStrafbarMitAuffang ⟨2026, 12, 31⟩ .grob ⟨10, 9⟩ nein = some ja ∧
    mindestStrafbarMitAuffang ⟨2026, 12, 31⟩ .keines ⟨10, 9⟩ nein = some nein ∧
    mindestStrafbarMitAuffang ⟨2026, 12, 31⟩ .leicht ⟨10, 10⟩ nein = some nein := by decide

/-- Ein Stück unter dem Soll, grob fahrlässig und möglich: strafbar. -/
theorem grob_ein_stueck_darunter :
    mindestStrafbar ⟨2026, 9, 1⟩ .grob false ⟨10, 9⟩ none nein = some ja ∧
    mindestStrafbar ⟨2026, 9, 1⟩ .grob false ⟨10, 10⟩ none nein = some nein ∧
    mindestStrafbar ⟨2026, 9, 1⟩ .grob false ⟨10, 9⟩ none offen = some offen ∧
    mindestStrafbar ⟨2024, 5, 3⟩ .grob false ⟨10, 9⟩ none nein = none := by decide

/-- Leicht fahrlässig beim Rotwild: drei Jahre zusammen ein Stück zu wenig; Region in beiden Lesarten genau 5 % (nicht
    strafbar), in beiden mehr (strafbar), nur in einer (offen). -/
theorem leicht_drei_jahre :
    mindestStrafbar ⟨2026, 9, 1⟩ .leicht true ⟨5, 5⟩ (some ⟨⟨5, 5⟩, ⟨5, 4⟩, ⟨5, 5⟩, ⟨100, 95⟩, ⟨300, 285⟩⟩) nein = some nein ∧
    mindestStrafbar ⟨2026, 9, 1⟩ .leicht true ⟨5, 5⟩ (some ⟨⟨5, 5⟩, ⟨5, 4⟩, ⟨5, 5⟩, ⟨100, 94⟩, ⟨300, 284⟩⟩) nein = some ja ∧
    mindestStrafbar ⟨2026, 9, 1⟩ .leicht true ⟨5, 5⟩ (some ⟨⟨5, 5⟩, ⟨5, 4⟩, ⟨5, 5⟩, ⟨100, 94⟩, ⟨300, 300⟩⟩) nein = some offen ∧
    mindestStrafbar ⟨2026, 9, 1⟩ .leicht true ⟨5, 5⟩ (some ⟨⟨5, 5⟩, ⟨5, 4⟩, ⟨5, 6⟩, ⟨100, 90⟩, ⟨300, 270⟩⟩) nein = some nein ∧
    mindestStrafbar ⟨2026, 9, 1⟩ .leicht true ⟨5, 0⟩ none nein = some offen := by decide

theorem fuenf_prozent_grenze_sbg :
    mindestPlanZulaessig 100 95 = true ∧ mindestPlanZulaessig 100 94 = false ∧ mindestPlanZulaessig 0 0 = true := by decide

theorem neunzig_prozent_grenze :
    anordnungMoeglich true 20 17 nein = ja ∧ anordnungMoeglich true 20 18 nein = nein ∧ anordnungMoeglich false 20 0 nein = nein ∧
    anordnungMoeglich true 20 18 ja = ja ∧ anordnungMoeglich true 20 18 offen = offen ∧ anordnungMoeglich true 20 17 offen = ja ∧
    anordnungMoeglich true 1000 899 nein = ja ∧
    anordnungMoeglich true 100 89 nein = ja ∧
    anordnungMoeglich true 100 90 nein = nein := by decide

theorem planpflicht_beispiele :
    planpflichtig ⟨2026, 9, 1⟩ .rot false .keiner = some true ∧ planpflichtig ⟨2026, 9, 1⟩ .rot true .keiner = some false ∧
    planpflichtig ⟨2026, 9, 1⟩ .gams true .verordnet = some false ∧ planpflichtig ⟨2026, 9, 1⟩ .reh true .keiner = some true ∧
    planpflichtig ⟨2026, 9, 1⟩ .schwarz false .keiner = some false ∧ planpflichtig ⟨2026, 9, 1⟩ .dam false .verordnet = some true ∧
    planpflichtig ⟨2026, 9, 1⟩ .kormoran false (.vogelOhneAnhang2 rfl) = some true ∧
    planpflichtig ⟨2024, 12, 31⟩ .reh false .keiner = none ∧
    vogelMoeglich .rot = false ∧
    vogelMoeglich .fuchs = false := by decide

theorem schonzeit_beispiele :
    schonzeitVerstoss ⟨2026, 5, 1⟩ .reh true false false = some true ∧ schonzeitVerstoss ⟨2026, 5, 1⟩ .reh true false true = some false ∧
    schonzeitVerstoss ⟨2026, 5, 1⟩ .sonstige false false false = some true ∧ schonzeitVerstoss ⟨2026, 5, 1⟩ .nutria true false false = some false ∧
    schonzeitVerstoss ⟨2025, 7, 31⟩ .reh true false false = none ∧ schonzeitVerstoss ⟨2025, 8, 1⟩ .reh true false false = some true := by decide

theorem notfall_beispiele :
    mussErlegen ⟨2026, 5, 1⟩ ⟨false, false, true⟩ = some true ∧ mussErlegen ⟨2026, 5, 1⟩ ⟨true, false, false⟩ = some true ∧
    mussErlegen ⟨2026, 5, 1⟩ ⟨false, true, false⟩ = some true ∧ mussErlegen ⟨2026, 5, 1⟩ ⟨false, false, false⟩ = some false ∧
    mussErlegen ⟨2002, 6, 30⟩ ⟨true, false, false⟩ = none := by decide

theorem anrechnung_beispiele_sbg :
    angerechnet ⟨2026, 9, 1⟩ (.gefangen false) = some offen ∧ angerechnet ⟨2026, 9, 1⟩ (.gefangen true) = some ja ∧
    angerechnet ⟨2026, 9, 1⟩ (.krankErlegt false false) = some offen ∧ angerechnet ⟨2026, 9, 1⟩ (.krankErlegt true false) = some ja ∧
    angerechnet ⟨2026, 9, 1⟩ (.gerissen true) = some ja ∧ angerechnet ⟨2019, 10, 15⟩ (.gerissen true) = none ∧
    hoechstUeberschritten ⟨2026, 9, 1⟩ 3 4 = some true ∧ hoechstUeberschritten ⟨2026, 9, 1⟩ 3 3 = some false ∧
    freiOhnePlan ⟨2026, 4, 20⟩ false 12 = some 12 ∧ freiOhnePlan ⟨2026, 4, 20⟩ true 12 = none := by decide

/-- Meldung: Erlegung am 1. September 2026 (Dienstag): fünf Tage enden am Sonntag, 6. September. Bis Sonntag rechtzeitig, am
    Montag offen, am Dienstag zu spät. -/
theorem meldung_sonntag_sbg :
    meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 6⟩ = some ja ∧ meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 7⟩ = some offen ∧
    meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ = some nein := by decide +kernel

/-- Jährlinge erst ab 2027. -/
theorem gruenvorlage_jaehrling :
    gruenvorlageNoetig ⟨2026, 12, 31⟩ .jaehrling true false none = some nein ∧
    gruenvorlageNoetig ⟨2027, 1, 1⟩ .jaehrling true false none = some ja ∧
    gruenvorlageNoetig ⟨2026, 9, 1⟩ .kalb true false none = some ja ∧
    gruenvorlageNoetig ⟨2026, 9, 1⟩ .hirsch true false none = some nein ∧
    gruenvorlageNoetig ⟨2026, 9, 1⟩ .tier false false none = some nein ∧
    gruenvorlageNoetig ⟨2026, 9, 1⟩ .tier true true none = some nein ∧
    gruenvorlageNoetig ⟨2026, 9, 1⟩ .tier true false (some ⟨2026, 9, 3⟩) = some nein ∧
    gruenvorlageNoetig ⟨2026, 9, 1⟩ .tier true false (some ⟨2026, 9, 9⟩) = some ja := by decide +kernel

theorem einvernehmen_beispiele_sbg :
    einvernehmen true ⟨2026, 3, 2⟩ (some ⟨2026, 3, 3⟩) ⟨2026, 4, 1⟩ = some ja ∧
    einvernehmen false ⟨2026, 3, 2⟩ none ⟨2026, 3, 10⟩ = some ja ∧ einvernehmen false ⟨2026, 3, 2⟩ none ⟨2026, 3, 9⟩ = some offen ∧
    einvernehmen false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) ⟨2026, 4, 1⟩ = some offen ∧
    einvernehmen false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 4, 1⟩ = some ja ∧
    einvernehmen false ⟨2026, 3, 4⟩ none ⟨2026, 3, 11⟩ = some offen := by
  decide +kernel

theorem meldepflicht_beispiele_sbg :
    meldepflichtig ⟨2026, 9, 1⟩ .schwarz false .keiner false = some ja ∧ meldepflichtig ⟨2026, 9, 1⟩ .fuchs false .keiner false = some nein ∧
    meldepflichtig ⟨2026, 9, 1⟩ .fuchs false .keiner true = some nein ∧ meldepflichtig ⟨2026, 9, 1⟩ .reh false .keiner true = some ja ∧
    meldepflichtig ⟨2026, 9, 1⟩ .sonstige false .keiner true = some offen ∧ meldepflichtig ⟨2026, 9, 1⟩ .gams true .keiner false = some nein ∧
    meldepflichtig ⟨2026, 9, 1⟩ .goldschakal false .keiner false = some ja := by decide

theorem strafe_beispiele_sbg :
    hoechststrafeEuro ⟨2026, 9, 1⟩ .schonzeit = some 10000 ∧ hoechststrafeEuro ⟨2026, 9, 1⟩ .notfallMeldung = some 3000 ∧
    jagdinhaberMitstrafbar false false = false ∧ jagdinhaberMitstrafbar true false = true := by decide

theorem plan_fristen :
    verordnungsDauerZulaessig 3 = true ∧ verordnungsDauerZulaessig 4 = false ∧
    aenderungRechtzeitig 2027 ⟨2027, 3, 15⟩ = some ja ∧ aenderungRechtzeitig 2027 ⟨2027, 3, 17⟩ = some nein ∧
    behoerdenPlanRechtzeitig 2026 ⟨2026, 6, 15⟩ = some ja ∧ behoerdenPlanRechtzeitig 2026 ⟨2026, 6, 17⟩ = some nein ∧
    mitteilungNoetig 2026 ⟨2026, 4, 20⟩ (some ⟨2026, 4, 15⟩) = some nein ∧ mitteilungNoetig 2026 ⟨2026, 4, 20⟩ none = some ja := by
  decide +kernel

theorem ersatz_und_gebiet :
    ersatzfreiheitsTage ⟨2026, 9, 1⟩ .notfallMeldung = some 7 ∧ ersatzfreiheitsTage ⟨2026, 9, 1⟩ .weidverbot = none ∧
    hoechststrafeEuro ⟨2026, 9, 1⟩ .weidverbot = some 10000 ∧
    imMassnahmengebiet true (planpflichtig ⟨2026, 9, 1⟩ .rot false .keiner) = none ∧
    imMassnahmengebiet false (planpflichtig ⟨2026, 9, 1⟩ .rot false .keiner) = some true := by decide

theorem notfall_meldung_beispiele_sbg :
    notfallMeldeStellen ⟨2026, 5, 1⟩ false = some [.hegemeister] ∧ notfallMeldeStellen ⟨2026, 5, 1⟩ true = some [.hegemeister, .jagdbehoerde] ∧
    notfallMeldeStellen ⟨2002, 6, 30⟩ true = none := by decide

theorem verfall_beispiele_sbg :
    verfall ⟨2026, 9, 1⟩ .schonzeit54 = some ⟨true, .trophaee⟩ ∧ verfall ⟨2026, 9, 1⟩ .abschuss61bis64 = some ⟨false, .trophaee⟩ ∧
    verfall ⟨2026, 9, 1⟩ .waffen70abs3ab = some ⟨false, .waffenUndGeraete⟩ ∧ verfall ⟨2026, 9, 1⟩ .greifvoegel103 = some ⟨true, .greifvoegelOderEulen⟩ ∧
    verfall ⟨2015, 2, 28⟩ .schonzeit54 = none ∧ einziehungNoetig ⟨2026, 9, 1⟩ ja nein = some nein ∧
    einziehungNoetig ⟨2026, 9, 1⟩ ja ja = some ja := by decide

theorem fristen_beispiele_sbg :
    anregungRechtzeitig 2026 ⟨2026, 1, 30⟩ = some ja ∧ anregungRechtzeitig 2026 ⟨2026, 2, 3⟩ = some nein ∧
    listeRechtzeitig 2026 ⟨2027, 1, 15⟩ = some ja ∧ listeRechtzeitig 2026 ⟨2027, 1, 19⟩ = some nein := by decide +kernel

end AustrianLawLean.SbgJagdG.Abschuss
