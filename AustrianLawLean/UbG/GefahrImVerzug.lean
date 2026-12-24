import AustrianLawLean.UbG.Entlassung
import AustrianLawLean.UbG.Geltung

/-!
# Gefahr im Verzug und Behandlung außerhalb der psychiatrischen Abteilung (§§ 37, 37a UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 37 (`NOR40245875`), § 37a (`NOR40245888`).

Zitate:
* **§ 37 UbG:** „Die Aufklärung, Unterstützung und Einwilligung des Patienten, die Verständigung und Zustimmung seines Vertreters sowie die gerichtliche Entscheidung sind nicht erforderlich, wenn mit der damit einhergehenden Verzögerung der medizinischen Behandlung für den Patienten eine Gefährdung des Lebens, die Gefahr einer schweren Schädigung der Gesundheit oder starke Schmerzen verbunden wären. Über die Notwendigkeit und Dringlichkeit einer Behandlung entscheidet der Abteilungsleiter. Dieser hat den Vertreter nachträglich von der Behandlung zu verständigen.“
* **§ 37a UbG:** „Muss eine medizinische Behandlung nicht psychiatrischer Art an einem untergebrachten Patienten außerhalb einer psychiatrischen Abteilung durchgeführt werden, so bleibt die Unterbringung bei Fortbestand der Voraussetzungen des § 3 Z 1 nach Maßgabe des § 32 Abs. 3 Z 2 und 3 für die Zeit der Behandlung aufrecht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 37 UbG: die Bestimmung entspreche dem bisherigen § 37 (angeglichen an §§ 252 Abs 4, 253 Abs 3 und 254 Abs 3 ABGB), neu sei, dass der
Patientenanwalt auch dann zu verständigen ist, wenn ein gewählter oder gesetzlicher Vertreter besteht. Zu § 37a: höchstens ‚24 Stunden‘, danach sei die Unterbringung aufzuheben.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm „UbG §37“ und im Volltext „§ 37 UbG“ (11 Treffer), „UbG §37a“ (0); VwGH, VfGH und LVwG nach Norm „UbG §37“ ohne Treffer.

* **OGH 7 Ob 168/18h** (30. Jänner 2019, `ECLI:AT:OGH0002:2019:0070OB00168.18H.0130.000`), zu § 37 in der alten Fassung: »§ 37 UbG erlaubt unter den angegebenen Voraussetzungen eine Behandlung ohne Zustimmung bzw ohne – wirksame – gerichtliche Genehmigung, nicht aber eine Behandlung gegen den bereits wirksam erklärten Willen einer einsichtsfähigen Person oder des kompetenten Vertreters oder entgegen einer vom Gericht wirksam verweigerten Genehmigung.« Eine Ausnahme nimmt der Gerichtshof für die missbräuchliche Weigerung des Vertreters einer nicht einsichtsfähigen Person an, wenn die gerichtliche Entscheidung zu spät käme und Leben oder Gesundheit ernstlich gefährdet sind (§ 283 Abs 3 ABGB in der damaligen Fassung).
* **OGH RS0132534** (`ECLI:AT:OGH0002:2019:RS0132534`, 7 Ob 168/18h, alte Fassung): »Einer missbräuchlichen Ausübung des Personensorgerechts kann auch gegenüber untergebrachten Personen keine endgültige Wirksamkeit zukommen.«

## Spannungen

### Eilfall und erklärter Wille

**Art:** Höchstgericht

§ 37 Satz 1 sagt nur, dass die Einwilligung, die Zustimmung und die gerichtliche Entscheidung nicht erforderlich sind. Der Wortlaut könnte heißen, dass es auf eine erklärte Ablehnung im
Eilfall nicht ankommt; OGH 7 Ob 168/18h liest § 37 (alte Fassung, gleich im Kern) als Verzicht nur auf das Einholen, nicht auf die Beachtung einer Weigerung. `gegenWeigerung` folgt dem
Gerichtshof. Zur neuen Fassung wurde keine Entscheidung gefunden.

### Eilfall und verbindliche Patientenverfügung

**Art:** Wortlaut

§ 37 erwähnt die Patientenverfügung nicht. § 12 PatVG lässt die medizinische Notfallversorgung nur unberührt, wenn die Suche nach einer Verfügung Leben oder Gesundheit ernstlich gefährden würde;
für eine bekannte verbindliche Verfügung sagt er nichts. 7 Ob 168/18h ist zur Ablehnung durch eine einsichtsfähige Person ergangen, nicht zur Verfügung. `gegenWeigerung` gibt bei
Gefahr im Verzug `.offen`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Starke Schmerzen.** § 37 und § 253 Abs 3 ABGB nennen starke Schmerzen, § 173 Abs 3 ABGB (Minderjährige) nicht.
* **Wen verständigen?** „den Vertreter“ ist im Sinn des § 2 Abs 3 Z 12 jeder Vertreter; die Erläuterungen verlangen den Patientenanwalt auch neben einem anderen Vertreter.

## Befunde

* **Ohne Verursachung durch die Verzögerung kein Eilfall** (`ubgGefahr_ohne_verzoegerung`): Die drei Gefahren allein genügen nicht.
* **Die nachträgliche Verständigung trifft jeden Vertreter** (`ubgGefahr_verstaendigung_beide`).
* **§ 37a hält die Unterbringung nur nach Maßgabe von § 32 Abs 3 Z 2 und 3 aufrecht** (`ubgGefahr_ausserhalb_rechnet_paragraf32`); eine psychiatrische Behandlung außerhalb erfasst § 37a nicht.

**Annahmen:**

* Die Gefahren sind Wertungen, die im Einzelfall beurteilt werden; die Verzögerung ist die durch das Einholen der in § 37 Satz 1 genannten Schritte bedingte.
* `gegenWeigerung` für den Vertreter einer nicht entscheidungsfähigen Person, der missbräuchlich ablehnt, folgt OGH 7 Ob 168/18h (alte Fassung; heutiges Recht: § 254 Abs 2 und 3 ABGB, nicht neu geprüft).
* Übergang: §§ 37 und 37a nach § 42 Abs 5 Z 2 (Beginn der Behandlung).

## Nicht modelliert

* Die medizinische Beurteilung der Gefahren und die Dringlichkeit; die Frage, ob sonst eine Behandlung zulässig ist (`UbG.Behandlung`, §§ 35 bis 36a).
* § 37a: Ob die Behandlung außerhalb der Abteilung stattfinden muss, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 37a UbG (Gefahr im Verzug, nachträgliche Verständigung, Behandlung außerhalb der Abteilung) | `ubgGefahr_drei_gefahren`, `ubgGefahr_ohne_verzoegerung`, `ubgGefahr_entfaellt_alle_sechs`, `ubgGefahr_verstaendigung_beide`, `ubgGefahr_weigerung_beispiele`, `ubgGefahr_missbrauch_nur_leben_oder_gesundheit`, `ubgGefahr_ausserhalb_rechnet_paragraf32`, `ubgGefahr_ausserhalb_beispiele`

namespace AustrianLawLean.UbG.GefahrImVerzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Voraussetzungen (Aufnahmeart)
open AustrianLawLean.UbG.Entlassung (Aufhebung aufhebungNachAbs3)

/-! ## Gefahr im Verzug (§ 37) -/

/-- Die Merkmale des § 37 Satz 1. -/
structure Notfall where
  /-- Gefährdung des Lebens. -/
  lebensgefahr : Wertung
  /-- Gefahr einer schweren Schädigung der Gesundheit. -/
  schwereSchaedigung : Wertung
  /-- Starke Schmerzen. -/
  starkeSchmerzen : Wertung
  /-- Die Gefahr ist mit der Verzögerung der Behandlung verbunden, die durch die verzichtbaren Schritte entstünde. -/
  durchVerzoegerung : Wertung
  deriving DecidableEq, Repr

/-- § 37 Satz 1: eine der drei Gefahren, verbunden mit der Verzögerung.

    @key 10002936/p37/t1/satz1 -/
def gefahrImVerzug (n : Notfall) : Wertung :=
  Wertung.und (Wertung.oder (Wertung.oder n.lebensgefahr n.schwereSchaedigung) n.starkeSchmerzen) n.durchVerzoegerung

/-- Die Schritte, die § 37 Satz 1 nennt. -/
inductive Erfordernis where
  /-- Aufklärung des Patienten. -/
  | aufklaerung
  /-- Unterstützung des Patienten. -/
  | unterstuetzung
  /-- Einwilligung des Patienten. -/
  | einwilligung
  /-- Verständigung des Vertreters. -/
  | verstaendigungVertreter
  /-- Zustimmung des Vertreters. -/
  | zustimmungVertreter
  /-- Gerichtliche Entscheidung. -/
  | gerichtlicheEntscheidung
  deriving DecidableEq, Repr

/-- § 37 Satz 1: die Schritte, die vor der Behandlung nicht erforderlich sind; `none`, wenn die Gefahr offen ist.

    @key 10002936/p37/t1/satz1 -/
def entfaellt (l : Lage) (n : Notfall) : Zeitlich (Option (List Erfordernis)) :=
  anwenden .ereignis l (match gefahrImVerzug n with
    | .ja => some [.aufklaerung, .unterstuetzung, .einwilligung, .verstaendigungVertreter, .zustimmungVertreter, .gerichtlicheEntscheidung]
    | .nein => some []
    | .offen => none)

/-- Wen § 37 Satz 3 nachträglich zu verständigen hat. -/
inductive Vertreter where
  /-- Der Patientenanwalt (§ 2 Abs 3 Z 12, § 14). -/
  | patientenanwalt
  /-- Der gewählte oder gesetzliche Vertreter. -/
  | gewaehltOderGesetzlich
  deriving DecidableEq, Repr

/-- § 37 Satz 3: die nachträgliche Verständigung nach einer Behandlung ohne die Schritte des Satzes 1; verständigt wird jeder bestellte Vertreter.

    @key 10002936/p37/t1/satz3 -/
def nachtraeglich (l : Lage) (ohneSchritteBehandelt patientenanwaltBestellt andererVertreter : Bool) : Zeitlich (List Vertreter) :=
  anwenden .ereignis l (if ohneSchritteBehandelt = true then
    (if patientenanwaltBestellt = true then [.patientenanwalt] else []) ++ (if andererVertreter = true then [.gewaehltOderGesetzlich] else [])
    else [])

/-! ## Gegen den erklärten Willen? -/

/-- Eine erklärte Ablehnung oder verweigerte Genehmigung, die der Behandlung entgegensteht. -/
inductive Weigerung where
  /-- Keine. -/
  | keine
  /-- Der entscheidungsfähige Patient lehnt ab. -/
  | patient
  /-- Der zuständige Vertreter lehnt wirksam ab. -/
  | vertreter
  /-- Das Gericht hat die Genehmigung wirksam verweigert. -/
  | gericht
  /-- Der Vertreter des nicht entscheidungsfähigen Patienten lehnt missbräuchlich ab. -/
  | vertreterMissbraeuchlich
  /-- Eine verbindliche Patientenverfügung steht entgegen. -/
  | patientenverfuegung
  deriving DecidableEq, Repr

/-- Darf trotz der Weigerung nach § 37 behandelt werden? `.ja` heißt: § 37 trägt; `.nein`: er trägt nicht; `.offen`: nicht entschieden. Bei
    missbräuchlicher Ablehnung des Vertreters nur Leben oder schwere Gesundheitsschädigung und wenn die gerichtliche Entscheidung zu spät käme (Lesart nach OGH 7 Ob 168/18h). -/
def gegenWeigerung (n : Notfall) (gerichtZuSpaet : Wertung) : Weigerung → Wertung
  | .keine => gefahrImVerzug n
  | .patient => .nein
  | .vertreter => .nein
  | .gericht => .nein
  | .vertreterMissbraeuchlich =>
    Wertung.und (Wertung.und (Wertung.oder n.lebensgefahr n.schwereSchaedigung) n.durchVerzoegerung) gerichtZuSpaet
  | .patientenverfuegung => Wertung.und (gefahrImVerzug n) .offen

/-! ## Behandlung außerhalb der psychiatrischen Abteilung (§ 37a) -/

/-- Folge des § 37a für die Unterbringung. -/
inductive Ausserhalb where
  /-- Die Unterbringung bleibt für die Zeit der Behandlung aufrecht. -/
  | bleibtAufrecht
  /-- Nach § 32 Abs 3 Z 2 oder 3 besteht die Pflicht zur Aufhebung. -/
  | aufzuheben
  /-- § 37a erfasst den Fall nicht (psychiatrische Behandlung, Behandlung nicht außerhalb nötig oder § 3 Z 1 liegt nicht mehr vor). -/
  | nichtNachParagraf37a
  /-- Ob § 3 Z 1 fortbesteht, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 37a: nicht psychiatrische Behandlung, die außerhalb der Abteilung durchgeführt werden muss, bei Fortbestand des § 3 Z 1; nach Maßgabe des § 32 Abs 3 Z 2 und 3
    (`stunden` seit der Behandlung außerhalb, `rueckfuehrungMoeglich`: rechtzeitig vor der gerichtlichen Entscheidung).

    @key 10002936/p37a/t1 -/
def ausserhalbBehandlung (l : Lage) (psychiatrisch mussAusserhalb : Bool) (paragraf3Z1 : Wertung) (art : Aufnahmeart) (stunden : Nat)
    (rueckfuehrungMoeglich : Bool) : Zeitlich Ausserhalb :=
  anwenden .ereignis l (if psychiatrisch = true ∨ mussAusserhalb = false then .nichtNachParagraf37a
    else match paragraf3Z1 with
      | .nein => .nichtNachParagraf37a
      | .offen => .offen
      | .ja => match aufhebungNachAbs3 art .ausserhalbBehandelt stunden rueckfuehrungMoeglich with
        | .keinePflicht => .bleibtAufrecht
        | .mussAufheben => .aufzuheben)

/-! ## Sätze -/

/-- § 37 Satz 1: Jede der drei Gefahren genügt für sich, wenn sie mit der Verzögerung verbunden ist. -/
theorem ubgGefahr_drei_gefahren :
    gefahrImVerzug ⟨.ja, .nein, .nein, .ja⟩ = .ja ∧ gefahrImVerzug ⟨.nein, .ja, .nein, .ja⟩ = .ja ∧
    gefahrImVerzug ⟨.nein, .nein, .ja, .ja⟩ = .ja ∧ gefahrImVerzug ⟨.nein, .nein, .nein, .ja⟩ = .nein ∧
    gefahrImVerzug ⟨.offen, .nein, .nein, .ja⟩ = .offen := by
  decide

/-- Ohne Verursachung durch die Verzögerung gibt es keinen Eilfall, welche Gefahr auch vorliegt. -/
theorem ubgGefahr_ohne_verzoegerung (a b c : Wertung) : gefahrImVerzug ⟨a, b, c, .nein⟩ = .nein := by
  cases a <;> cases b <;> cases c <;> rfl

/-- § 37 Satz 1: Im Eilfall entfallen alle sechs Schritte; ohne Eilfall keiner; bei offener Gefahr ist nichts entschieden. -/
theorem ubgGefahr_entfaellt_alle_sechs :
    entfaellt Geltung.neu ⟨.ja, .nein, .nein, .ja⟩ =
      .geprueft (some [.aufklaerung, .unterstuetzung, .einwilligung, .verstaendigungVertreter, .zustimmungVertreter, .gerichtlicheEntscheidung]) ∧
    entfaellt Geltung.neu ⟨.nein, .nein, .nein, .ja⟩ = .geprueft (some []) ∧
    entfaellt Geltung.neu ⟨.offen, .nein, .nein, .ja⟩ = .geprueft none ∧
    entfaellt ⟨some ⟨2023, 6, 30⟩, none⟩ ⟨.ja, .nein, .nein, .ja⟩ = .nichtNeueFassung ∧
    entfaellt ⟨none, none⟩ ⟨.ja, .nein, .nein, .ja⟩ = .uebergangOffen := by
  decide

/-- § 37 Satz 3: Bestehen Patientenanwalt und anderer Vertreter, sind beide zu verständigen; ohne Vertreter und ohne Behandlung niemand. -/
theorem ubgGefahr_verstaendigung_beide :
    nachtraeglich Geltung.neu true true true = .geprueft [.patientenanwalt, .gewaehltOderGesetzlich] ∧
    nachtraeglich Geltung.neu true true false = .geprueft [.patientenanwalt] ∧
    nachtraeglich Geltung.neu true false true = .geprueft [.gewaehltOderGesetzlich] ∧
    nachtraeglich Geltung.neu true false false = .geprueft [] ∧
    nachtraeglich Geltung.neu false true true = .geprueft [] := by
  decide

/-- Gegen eine wirksame Weigerung trägt § 37 nach der Rechtsprechung nicht; die Verfügung bleibt offen. -/
theorem ubgGefahr_weigerung_beispiele :
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .nein .keine = .ja ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .ja .patient = .nein ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .ja .vertreter = .nein ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .ja .gericht = .nein ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .ja .vertreterMissbraeuchlich = .ja ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .nein .vertreterMissbraeuchlich = .nein ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .nein⟩ .ja .vertreterMissbraeuchlich = .nein ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .ja .patientenverfuegung = .offen ∧
    gegenWeigerung ⟨.nein, .nein, .nein, .ja⟩ .ja .patientenverfuegung = .nein := by
  decide

/-- Bei missbräuchlicher Weigerung genügen starke Schmerzen allein nicht (anders als ohne Weigerung). -/
theorem ubgGefahr_missbrauch_nur_leben_oder_gesundheit :
    gegenWeigerung ⟨.nein, .nein, .ja, .ja⟩ .ja .keine = .ja ∧
    gegenWeigerung ⟨.nein, .nein, .ja, .ja⟩ .ja .vertreterMissbraeuchlich = .nein ∧
    gegenWeigerung ⟨.nein, .ja, .nein, .ja⟩ .ja .vertreterMissbraeuchlich = .ja := by
  decide

/-- § 37a: Bleibt die Behandlung nicht psychiatrisch und § 3 Z 1 bestehen, entscheidet § 32 Abs 3 über die Aufhebung. -/
theorem ubgGefahr_ausserhalb_rechnet_paragraf32 (art : Aufnahmeart) (stunden : Nat) (r : Bool) :
    ausserhalbBehandlung Geltung.neu false true .ja art stunden r =
      .geprueft (if aufhebungNachAbs3 art .ausserhalbBehandelt stunden r = .keinePflicht then .bleibtAufrecht else .aufzuheben) := by
  unfold ausserhalbBehandlung
  cases h : aufhebungNachAbs3 art .ausserhalbBehandelt stunden r <;> simp [anwenden] <;> decide

/-- § 37a: die vier Ausgänge. -/
theorem ubgGefahr_ausserhalb_beispiele :
    ausserhalbBehandlung Geltung.neu false true .ja .ohneVerlangen 10 true = .geprueft .bleibtAufrecht ∧
    ausserhalbBehandlung Geltung.neu false true .ja .ohneVerlangen 30 true = .geprueft .aufzuheben ∧
    ausserhalbBehandlung Geltung.neu false true .ja .ohneVerlangen 10 false = .geprueft .aufzuheben ∧
    ausserhalbBehandlung Geltung.neu true true .ja .ohneVerlangen 10 true = .geprueft .nichtNachParagraf37a ∧
    ausserhalbBehandlung Geltung.neu false false .ja .ohneVerlangen 10 true = .geprueft .nichtNachParagraf37a ∧
    ausserhalbBehandlung Geltung.neu false true .nein .ohneVerlangen 10 true = .geprueft .nichtNachParagraf37a ∧
    ausserhalbBehandlung Geltung.neu false true .offen .ohneVerlangen 10 true = .geprueft .offen := by
  decide

/- @nicht-modelliert 10002936/p37/t1/satz2: reine Zuständigkeit des Abteilungsleiters für die Beurteilung -/

end AustrianLawLean.UbG.GefahrImVerzug
