import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Hausbesorgergesetz: Pflichten, Dienstwohnung, Verbote und Übergang (§§ 4, 6, 13, 16, 25 bis 28, 30 HbG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970 (Gesetzesnummer
`10008251`): § 4 (`NOR12096140`), § 6 (`NOR12096142`), § 13 (`NOR12096149`), § 16 (`NOR12096154`), § 25 (`NOR12096163`),
§ 26 (`NOR12096164`), § 27 (`NOR12096165`), § 28 (`NOR12096166`), § 30 (`NOR12096168`).

Zitate:
* **§ 4 Abs 1 Z 1 HbG (Einleitung):** „die Sorge für die regelmäßige Reinigung der im folgenden angeführten, zum Haus
  gehörigen, der Benutzung durch alle oder wenigstens durch mehrere Hausbewohner zugänglichen Räume, soweit sich deren
  Verschmutzung aus der regelmäßigen und üblichen Benützung ergibt.“
* **§ 4 Abs 1 Z 1 lit a HbG:** „das Reinigen der Stiegen, Gänge und Wasserleitungsmuscheln und der auf Stiegen, Gängen und
  Wasserleitungsmuscheln befindlichen, aus Metall und aus sonstigem Material gefertigten Bestandteile sowie das Kehren der Höfe,
  soweit Stiegen, Gänge, Wasserleitungsmuscheln und Höfe allen Hausbewohnern zugänglich sind, wobei Stiegen und Gänge einmal
  wöchentlich zu kehren und einmal wöchentlich nach vorherigem Kehren zu waschen, Höfe einmal wöchentlich zu kehren und
  Wasserleitungsmuscheln einmal wöchentlich zu reinigen sind,“
* **§ 4 Abs 1 Z 1 lit b und c HbG:** „das Reinigen der Waschküche und des zum Wäschetrocknen bestimmten Raumes einmal
  monatlich,“ „das Kehren des Kellers, ausgenommen der zu den einzelnen Wohnungen oder anderen Räumlichkeiten gehörigen
  Kellerabteile, einmal monatlich,“
* **§ 4 Abs 1 Z 1 lit d HbG:** „das Putzen der Stiegenhaus- und Gangfenster, ausgenommen Gangfenster, die zu Wohnungen oder
  anderen Räumlichkeiten gehören, dreimal jährlich in angemessenen Zeitabständen, wenn die Stöcke und Rahmen der Stiegenhaus- und
  Gangfenster und deren Verankerung in gutem Zustand, die Glasscheiben gut verkittet, Sicherheitshaken angebracht sind,
  Sicherheitsgürtel zur Verfügung gestellt werden und außerdem solche Reinigungsarbeiten ohne besondere Gefahr von jedermann
  verrichtet werden können,“
* **§ 4 Abs 2 HbG:** „Die Pflicht zum Öffnen des Haustores während der vorgeschriebenen Sperrzeit entfällt, wenn durch
  entsprechende technische Vorkehrungen am Haus (Rufanlage und Toröffnungsanlage) oder durch andere geeignete Maßnahmen dafür
  Sorge getragen ist, daß das Haustor auf Verlangen der Hausbewohner oder solcher Personen, die am Eintritt ein berechtigtes
  Interesse haben, wie insbesondere auf Verlangen von behördlichen Organen in Ausübung ihres Dienstes, geöffnet wird.“
* **§ 4 Abs 3 HbG:** „Andere Dienstleistungen, die mit dem Hausbetrieb im Zusammenhang stehen, müssen ausdrücklich vereinbart
  werden und sind besonders zu entlohnen.“
* **§ 6 HbG:** „Der Hausbesorger ist zur Verschwiegenheit über die Privat- und Familienverhältnisse der Hausbewohner verpflichtet
  und darf hierüber nur behördlichen Organen, die sich als solche ausweisen, und in den Fällen des § 3 auch dem Hauseigentümer
  Auskunft geben.“
* **§ 13 Abs 1 HbG:** „Dem Hausbesorger ist eine den gesundheits-, bau- und feuerpolizeilichen Vorschriften entsprechende, für die
  dauernde Bewohnung bestimmte, baulich in sich abgeschlossene, normal ausgestattete Wohnung, die mindestens aus Zimmer, Küche,
  Vorraum, Klosett und Badegelegenheit (Baderaum oder Badenische) zu bestehen hat, als Dienstwohnung unentgeltlich einzuräumen.“
* **§ 13 Abs 3 HbG:** „Für die Kosten des Stromverbrauches hat der Hauseigentümer an den Hausbesorger einen monatlichen
  Pauschalbetrag zu leisten, der den Kosten eines Stromverbrauches von 16 kWh entspricht.“
* **§ 13 Abs 4 HbG:** „Die Vornahme von Änderungen an der Dienstwohnung, die einer baubehördlichen Bewilligung nicht bedürfen und
  einem wichtigen Interesse des Hausbesorgers dienen, kann der Hauseigentümer nicht untersagen, falls durch die Änderung keine
  Schädigung für das Haus, für den Hauseigentümer oder die Hausbewohner herbeigeführt wird. Die Kosten hat der Hausbesorger zu
  tragen. Nach Beendigung des Dienstverhältnisses hat der Hausbesorger den früheren Zustand wieder herzustellen, wenn nicht ein
  Einverständnis über die Belassung erzielt wird.“
* **§ 16 HbG:** „Dem Hausbesorger ist es gestattet, wenn nichts anderes schriftlich vereinbart worden ist, einen anderen Beruf
  auszuüben.“
* **§ 25 HbG:** „Der Hauseigentümer ist verpflichtet, dem Hausbesorger bei Beendigung des Dienstverhältnisses ein schriftliches
  Zeugnis über die Dauer und Art der Dienstleistung auszustellen. Andere Angaben darf das Zeugnis nicht enthalten.“
* **§ 26 HbG:** „(1) Dem Hauseigentümer ist es verboten, Sicherstellungen vom Hausbesorger zu verlangen oder entgegenzunehmen, es
  sei denn, daß der Hausbesorger vom Hauseigentümer auf Grund einer Vereinbarung mit der Einhebung des Mietzinses betraut ist. In
  diesem Falle kann der Hauseigentümer zur Sicherstellung des Mietzinses eine dem anvertrauten Betrage entsprechende
  Sicherstellung in Form vinkulierter Wertpapiere oder solcher Einlagebücher verlangen. (2) Sicherstellungen, die entgegen den
  Vorschriften dieses Bundesgesetzes geleistet wurden, können vom Hausbesorger jederzeit zurückgefordert werden.“
* **§ 27 HbG:** „Vereinbarungen, wonach jemand für die Überlassung eines Hausbesorgerpostens dem Hauseigentümer, dem allfälligen
  früheren Hausbesorger oder sonst jemandem etwas zu leisten hat, sind rechtsunwirksam.“
* **§ 28 HbG:** „Die Rechte, die dem Hausbesorger auf Grund der Bestimmungen des § 4 Abs. 3, der §§ 7, 8 und 10, des § 13 –
  sofern nicht gemäß dessen Abs. 5 auf den Anspruch auf Dienstwohnung schriftlich verzichtet wurde –, der §§ 14, 15, 17 Abs. 2,
  18, 19, 21 und 23 bis 26 zustehen, können durch Vereinbarung weder aufgehoben noch beschränkt werden.“
* **§ 30 Abs 2 und 3 HbG:** „(2) Die Bestimmung über die Mindestgröße und Mindestausstattung der Dienstwohnung (§ 13 Abs. 1)
  findet Anwendung auf Gebäude, für die die Baubewilligung nach Inkrafttreten dieses Bundesgesetzes erteilt wird. (3)
  Dienstwohnungen in Gebäuden, für die die Baubewilligung nach dem Inkrafttreten des Bundesgesetzes vom 23. Jänner 1957, BGBl.
  Nr. 27, das ist der 1. April 1957, erteilt wurden, oder Dienstwohnungen in Gebäuden, in denen nach diesem Zeitpunkt ein
  Hausbesorgerposten neu geschaffen wurde, haben aus mindestens einem Wohn- und einem Kochraum zu bestehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Webseite, Justiz): Norm „HbG §4“ (22 Rechtssätze), „HbG §5“ (einer), „HbG §16“ (einer), „HbG §30“
(zwei), „HbG §26“ und „HbG §27“ (keine Treffer).

* **OGH RS0062970** (9 ObA 178/93; ECLI:AT:OGH0002:1993:RS0062970): »Für das Entstehen der Lohnzahlungspflicht für erbrachte
  Dienstleistungen eines Hausbesorgers gemäß § 4 Abs 3 HbG genügt auch eine konkludente Vereinbarung.« Siehe Spannungen.
* **OGH RS0062947** (8 ObA 260/94; ECLI:AT:OGH0002:1994:RS0062947): »Unter die anderen Dienstleistungen im Sinne des § 4 Abs 3 HbG
  fallen alle außerordentlichen Reinigungsarbeiten, die im Zusammenhang mit der Beseitigung übermäßiger Verschmutzung entstehen«.
  Sie sind gesondert zu vereinbaren und zu entlohnen; `reinigungstakt` antwortet dafür `Reinigung.nichtGeregelt`.
* **OGH RS0062904** (ECLI:AT:OGH0002:1994:RS0062904): »Laubengänge sind als Gänge im Sinne des § 4 Abs 1 Z 1 lit a HbG zu
  qualifizieren.« Die Eingabe `Flaeche.gang` umfasst sie.
* **OGH RS0062905** (ECLI:AT:OGH0002:1974:RS0062905): »Der Hausbesorger ist nur in dem sich nach § 93 Abs 1 StVO ergebenden
  Umfang zum Reinigen und Bestreuen von Gehsteigen verpflichtet; nur diese Arbeiten sind mit dem Entgelt nach § 7 HbG
  abgegolten.« Der Umfang nach der StVO ist nicht modelliert.
* **OGH RS0062879** (ECLI:AT:OGH0002:1971:RS0062879): Die Pflichten der §§ 3 und 4 »schließen die Möglichkeit nicht aus, daneben
  einer anderen Beschäftigung nachzugehen«. Deckt sich mit § 16.
* **OGH RS0063269** betrifft das Mindestmaß der Hausbesorgerordnungs-Novelle 1957 für Althäuser, nicht § 30 HbG: nicht übernommen.

## Spannungen

### Zusatzdienste: ‚ausdrücklich‘ im Text, auch schlüssig nach dem OGH
**Art:** Einschränkung

**Wortlaut:** § 4 Abs 3 HbG „Andere Dienstleistungen, die mit dem Hausbetrieb im Zusammenhang stehen, müssen ausdrücklich
vereinbart werden und sind besonders zu entlohnen.“

**Rechtsprechung:** OGH RS0062970 (9 ObA 178/93, 29. 10. 1993): »Für das Entstehen der Lohnzahlungspflicht für erbrachte
Dienstleistungen eines Hausbesorgers gemäß § 4 Abs 3 HbG genügt auch eine konkludente Vereinbarung.«

**Modell:** Beide Lesarten getrennt: `zusatzdienstLohnWortlaut` und `zusatzdienstLohnOgh`; `zusatzdienst_schluessig` zeigt den
Unterschied (nur für den Entgeltanspruch für schon erbrachte Dienste).

## Geltungsbeginn

Nur Dienstverhältnisse, die vor dem 1. Juli 2000 abgeschlossen wurden (§ 31 Abs 5, `HbG.Geltung`); das Gesetz trat am 1. Juli 1970
in Kraft (§ 31 Abs 1). Die hier zitierten Paragraphen haben im RIS nur eine Fassung; § 13 wurde 1971 geändert (BGBl. Nr.
314/1971), der Wortlaut davor liegt dort nicht vor. Die Funktionen führen keinen Stichtag. Die Mindestausstattung der Dienstwohnung hängt nach § 30 vom Tag der Baubewilligung ab (`mindestausstattung`).

## Befunde

* **§ 28 nennt § 20 nicht** (`zwingend_grenzen`): Zwingend sind die Rechte aus § 21 (Austritt), § 18 und § 19, nicht aber § 20
  (Entlassungsgründe), § 16, § 22 oder § 6. Ob eine Vereinbarung über diese Bestimmungen wirksam ist, sagt § 28 nicht.
* **Stiegen und Höfe nur, wenn allen zugänglich** (`reinigung_lit_a_alle`): Der Einleitungssatz der Z 1 nennt Räume, die ‚alle
  oder wenigstens mehrere‘ Hausbewohner nutzen, lit a verlangt ‚allen‘ (Wortlaut; ein nur von mehreren genutzter Hof fällt nach
  lit a nicht darunter; die Gegenlesart aus dem Einleitungssatz zeigt `reinigung_lesarten`).
* **Fensterputzen nur bei allen Sicherungen** (`fenster_nur_bei_allen_sicherungen`): Fehlt eine der sechs Voraussetzungen, besteht
  keine Pflicht.
* **Am Stichtag selbst offen** (`ausstattung_grenzen`): § 30 sagt „nach“ dem 1. April 1957 und „nach Inkrafttreten“; am
  1. April 1957 und am 1. Juli 1970 lässt das Modell die Frage `offen`.

## Nicht modelliert

* § 3 (Anzeige von Gebrechen, Hausordnung: Pflichten; Folgen allenfalls nach § 20 Z 4).
* § 4 Abs 1 Z 1 lit e (Gehsteige), Abs 1 Z 2 (Beleuchtung, Wasserleitung, Haustor, Dienstgänge), Abs 4 (Anwesenheit) und
  Abs 5 (Arbeitsausmaß).
* § 13 Abs 2 (Instandhaltung), Abs 5 (Verzicht, nur als Eingabe) und Abs 6 (Entgelt statt Dienstwohnung).

* Welche Räume „zugänglich“ sind und was die Pflichten des Hauseigentümers zur Gehsteigreinigung verlangen: Eingaben. Ob die
  Verschmutzung aus der regelmäßigen und üblichen Benützung stammt, ist eine Wertung (`reinigungstakt`).
* Die Beseitigung außergewöhnlicher Verschmutzung (§ 4 Abs 3, RS0062947) nach Vereinbarung und Entgelt; `fensterputzenJaehrlich`
  betrifft nur das regelmäßige Putzen.
* § 5 (Schlüssel), § 10 (Sperrgeld), § 7 Abs 3 bis 7, §§ 8, 9, 11, 12 (Entgelt),
  § 29 (günstigere Ansprüche).
* Die Verweisung von § 14a auf das EFZG; das Verhältnis zu anderen Gesetzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 13, 16, 25 bis 28, 30 HbG | `zwingend_grenzen`, `zusatzdienst_schluessig`, `reinigung_lit_a_alle`, `fenster_nur_bei_allen_sicherungen`, `ausstattung_grenzen`

namespace AustrianLawLean.HbG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Reinigung (§ 4 Abs 1 Z 1) -/

/-- Die Flächen und Teile des Hauses aus § 4 Abs 1 Z 1. -/
inductive Flaeche where
  | stiege
  | gang
  | hof
  | wasserleitungsmuschel
  | waschkueche
  | trockenraum
  /-- Keller ohne die Abteile der Wohnungen. -/
  | keller
  /-- Kellerabteil einer Wohnung oder Räumlichkeit. -/
  | kellerabteil
  deriving DecidableEq, Repr

/-- Wie oft. -/
inductive Takt where
  | woechentlich
  | monatlich
  deriving DecidableEq, Repr

/-- Für wen die Fläche zugänglich ist. -/
inductive Zugang where
  | alle
  | mehrere
  | einzelne
  deriving DecidableEq, Repr

/-- Ergebnis zur regelmäßigen Reinigung nach § 4 Abs 1 Z 1 lit a bis c. -/
inductive Reinigung where
  /-- Pflicht in diesem Takt. -/
  | pflicht (takt : Takt)
  /-- lit a bis c treffen die Fläche nicht. -/
  | keine
  /-- Die Verschmutzung stammt nicht aus der regelmäßigen und üblichen Benützung: § 4 Abs 1 Z 1 erfasst sie nicht
      (besonders zu vereinbaren und zu entlohnen nach § 4 Abs 3, RS0062947). -/
  | nichtGeregelt
  /-- Offen, ob die Verschmutzung aus der regelmäßigen und üblichen Benützung stammt. -/
  | offen
  deriving DecidableEq, Repr

/-- Nur die Fläche und ihre Zugänglichkeit: Takt nach lit a bis c. lit a verlangt Zugänglichkeit für **alle**, lit b und c
    mindestens mehrere Bewohner (**Lesart** nach dem Wortlaut der lit a). -/
def taktNachFlaeche : Flaeche → Zugang → Option Takt
  | .stiege, .alle | .gang, .alle | .hof, .alle | .wasserleitungsmuschel, .alle => some .woechentlich
  | .waschkueche, .alle | .waschkueche, .mehrere | .trockenraum, .alle | .trockenraum, .mehrere | .keller, .alle
  | .keller, .mehrere => some .monatlich
  | _, _ => none

/-- Gegenlesart zu lit a: Nach dem Einleitungssatz der Z 1 genügt Zugänglichkeit für mehrere Bewohner; ‚allen‘ in lit a meint
    dann alle, die auf die Fläche angewiesen sind (etwa bei zwei getrennten Stiegen). -/
def taktNachFlaecheGegenlesart (f : Flaeche) (z : Zugang) : Option Takt :=
  match f, z with
  | .stiege, .mehrere | .gang, .mehrere | .hof, .mehrere | .wasserleitungsmuschel, .mehrere => some .woechentlich
  | _, _ => taktNachFlaeche f z

/-- § 4 Abs 1 Z 1: „soweit sich deren Verschmutzung aus der regelmäßigen und üblichen Benützung ergibt“. -/
def mitBenuetzung (takt : Option Takt) (ausUeblicherBenuetzung : Wertung) : Reinigung :=
  match takt, ausUeblicherBenuetzung with
  | none, _ => .keine
  | some t, .ja => .pflicht t
  | some _, .nein => .nichtGeregelt
  | some _, .offen => .offen

/-- § 4 Abs 1 Z 1 lit a bis c: Wie oft ist die Fläche zu kehren, zu reinigen (lit a und b) bzw. zu kehren (lit c)?
    `ausUeblicherBenuetzung`: Die Verschmutzung ergibt sich aus der regelmäßigen und üblichen Benützung (Wertung). Zur Lesart der
    Zugänglichkeit: `taktNachFlaeche`, Gegenlesart `reinigungstaktGegenlesart`, Unterschied `reinigung_lesarten`. -/
def reinigungstakt (f : Flaeche) (z : Zugang) (ausUeblicherBenuetzung : Wertung) : Reinigung :=
  mitBenuetzung (taktNachFlaeche f z) ausUeblicherBenuetzung

/-- `reinigungstakt` nach der Gegenlesart zu lit a. -/
def reinigungstaktGegenlesart (f : Flaeche) (z : Zugang) (ausUeblicherBenuetzung : Wertung) : Reinigung :=
  mitBenuetzung (taktNachFlaecheGegenlesart f z) ausUeblicherBenuetzung

instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Reinigung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Reinigung.offen

/-- **Satz (Monotonie):** Entscheidet man die Wertung, bleibt jedes entschiedene Ergebnis. -/
theorem reinigungstakt_monoton (f : Flaeche) (z : Zugang) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => reinigungstakt f z w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show reinigungstakt f z a = Reinigung.offen ∨ reinigungstakt f z a = reinigungstakt f z a'
  rcases h' with rfl | rfl
  · cases f <;> cases z <;> cases a' <;> decide
  · exact Or.inr rfl

/-- **Satz (außergewöhnliche Verschmutzung):** Wo lit a bis c die Fläche treffen, erfassen sie eine Verschmutzung außerhalb der
    üblichen Benützung nicht; wo sie die Fläche nicht treffen, ändert die Wertung nichts. -/
theorem reinigung_benuetzung :
    reinigungstakt .stiege .alle .ja = .pflicht .woechentlich ∧ reinigungstakt .stiege .alle .nein = .nichtGeregelt ∧
    reinigungstakt .stiege .alle .offen = .offen ∧ reinigungstakt .keller .mehrere .nein = .nichtGeregelt ∧
    reinigungstakt .kellerabteil .alle .nein = .keine ∧ reinigungstakt .kellerabteil .alle .offen = .keine := by decide

/-- **Satz (die Lesarten trennen sich):** bei einer nur mehreren Bewohnern zugänglichen Stiege. -/
theorem reinigung_lesarten :
    reinigungstakt .stiege .mehrere .ja = .keine ∧ reinigungstaktGegenlesart .stiege .mehrere .ja = .pflicht .woechentlich ∧
    reinigungstaktGegenlesart .stiege .alle .ja = reinigungstakt .stiege .alle .ja ∧
    reinigungstaktGegenlesart .keller .mehrere .nein = reinigungstakt .keller .mehrere .nein := by decide

/-- § 4 Abs 1 Z 1 lit a: Stiegen und Gänge sind wöchentlich auch zu waschen (nach dem Kehren). -/
def auchZuWaschen (f : Flaeche) : Bool := f == .stiege || f == .gang

/-- **Satz (lit a verlangt alle):** Stiegen, Gänge, Höfe und Wasserleitungsmuscheln, die nur mehreren Bewohnern zugänglich sind,
    trifft keine Pflicht nach lit a. -/
theorem reinigung_lit_a_alle :
    reinigungstakt .stiege .mehrere .ja = .keine ∧ reinigungstakt .gang .mehrere .ja = .keine ∧
    reinigungstakt .hof .mehrere .ja = .keine ∧ reinigungstakt .wasserleitungsmuschel .mehrere .ja = .keine ∧
    reinigungstakt .stiege .alle .ja = .pflicht .woechentlich ∧
    reinigungstakt .waschkueche .mehrere .ja = .pflicht .monatlich := by decide

/-- **Beispiele:** Kellerabteile nie; der Keller monatlich; gewaschen werden nur Stiegen und Gänge. -/
theorem reinigung_beispiele :
    reinigungstakt .kellerabteil .alle .ja = .keine ∧ reinigungstakt .keller .alle .ja = .pflicht .monatlich ∧
    reinigungstakt .keller .einzelne .ja = .keine ∧ auchZuWaschen .stiege = true ∧ auchZuWaschen .hof = false := by decide

/-- Die sechs Voraussetzungen des Fensterputzens (§ 4 Abs 1 Z 1 lit d). -/
structure Fensterlage where
  stoeckeRahmenVerankerungGut : Bool
  scheibenVerkittet : Bool
  sicherheitshaken : Bool
  sicherheitsguertel : Bool
  ohneBesondereGefahr : Bool
  /-- Kein Gangfenster, das zu einer Wohnung oder Räumlichkeit gehört. -/
  nichtZuWohnungGehoerig : Bool

/-- § 4 Abs 1 Z 1 lit d: Pflicht zum Fensterputzen: dreimal jährlich, `none` wenn eine Voraussetzung fehlt. -/
def fensterputzenJaehrlich (l : Fensterlage) : Option Nat :=
  if l.stoeckeRahmenVerankerungGut && l.scheibenVerkittet && l.sicherheitshaken && l.sicherheitsguertel &&
      l.ohneBesondereGefahr && l.nichtZuWohnungGehoerig then some 3
  else none

/-- **Satz (nur bei allen Sicherungen):** Besteht die Pflicht, liegen alle sechs Voraussetzungen vor. -/
theorem fenster_nur_bei_allen_sicherungen (l : Fensterlage) (h : fensterputzenJaehrlich l = some 3) :
    l.stoeckeRahmenVerankerungGut = true ∧ l.scheibenVerkittet = true ∧ l.sicherheitshaken = true ∧
    l.sicherheitsguertel = true ∧ l.ohneBesondereGefahr = true ∧ l.nichtZuWohnungGehoerig = true := by
  unfold fensterputzenJaehrlich at h
  split at h
  · rename_i hh
    simpa [Bool.and_eq_true, and_assoc] using hh
  · cases h

example : (⟨true, true, true, true, true, true⟩ : Fensterlage).sicherheitsguertel = true :=
  (fenster_nur_bei_allen_sicherungen ⟨true, true, true, true, true, true⟩ (by decide)).2.2.2.1

/-- **Beispiele:** Alle Voraussetzungen: dreimal jährlich; ohne Sicherheitsgürtel keine Pflicht. -/
theorem hbg_fenster_beispiele :
    fensterputzenJaehrlich ⟨true, true, true, true, true, true⟩ = some 3 ∧
    fensterputzenJaehrlich ⟨true, true, true, false, true, true⟩ = none ∧
    fensterputzenJaehrlich ⟨true, true, true, true, true, false⟩ = none := by decide

/-! ## Haustor, andere Dienste, Verschwiegenheit, Nebenberuf (§§ 4 Abs 2 und 3, 6, 16) -/

/-- § 4 Abs 2: Muss der Hausbesorger in der Sperrzeit auf Verlangen öffnen? Nein, wenn Rufanlage mit Toröffnung oder eine andere
    geeignete Maßnahme dafür sorgt. -/
def toroeffnenPflicht (oeffnungGesichert : Bool) : Bool := !oeffnungGesichert

/-- Wie die Zusatzdienstleistung vereinbart wurde (§ 4 Abs 3). -/
inductive Vereinbarung where
  | ausdruecklich
  | schluessig
  | keine
  deriving DecidableEq, Repr

/-- § 4 Abs 3 nach dem Wortlaut: Besonderes Entgelt für erbrachte Zusatzdienste, wenn sie ausdrücklich vereinbart waren. -/
def zusatzdienstLohnWortlaut : Vereinbarung → Bool
  | .ausdruecklich => true
  | _ => false

/-- § 4 Abs 3 nach OGH RS0062970: Für erbrachte Dienste genügt auch eine konkludente (schlüssige) Vereinbarung. -/
def zusatzdienstLohnOgh : Vereinbarung → Bool
  | .ausdruecklich | .schluessig => true
  | .keine => false

/-- **Rechtsprechungssatz (OGH RS0062970):** Bei schlüssiger Vereinbarung gehen Wortlaut und Rechtsprechung auseinander, sonst
    nicht. -/
theorem zusatzdienst_schluessig :
    zusatzdienstLohnWortlaut .schluessig = false ∧ zusatzdienstLohnOgh .schluessig = true ∧
    (∀ v, v ≠ .schluessig → zusatzdienstLohnWortlaut v = zusatzdienstLohnOgh v) := by
  refine ⟨rfl, rfl, fun v hv => ?_⟩
  cases v <;> first
    | rfl
    | exact absurd rfl hv

example : zusatzdienstLohnWortlaut .keine = zusatzdienstLohnOgh .keine :=
  zusatzdienst_schluessig.2.2 .keine (by decide)

/-- Wer eine Auskunft über Privat- und Familienverhältnisse verlangt. -/
inductive Empfaenger where
  | behoerdlichesOrgan (ausgewiesen : Bool)
  | hauseigentuemer
  | sonst
  deriving DecidableEq, Repr

/-- § 6: Darf der Hausbesorger Auskunft geben? Ausgewiesenen behördlichen Organen; dem Hauseigentümer in den Fällen des § 3
    (Anzeige von Gebrechen und Beachtung der Hausordnung, `inDenFaellenDes3`). -/
def auskunftErlaubt (e : Empfaenger) (inDenFaellenDes3 : Bool) : Bool :=
  match e with
  | .behoerdlichesOrgan a => a
  | .hauseigentuemer => inDenFaellenDes3
  | .sonst => false

/-- **Beispiele (§ 6):** Nur ausgewiesene Organe; der Eigentümer nur in den Fällen des § 3; sonst niemand. -/
theorem verschwiegenheit_beispiele :
    auskunftErlaubt (.behoerdlichesOrgan true) false = true ∧ auskunftErlaubt (.behoerdlichesOrgan false) true = false ∧
    auskunftErlaubt .hauseigentuemer true = true ∧ auskunftErlaubt .hauseigentuemer false = false ∧
    auskunftErlaubt .sonst true = false ∧ toroeffnenPflicht true = false ∧ toroeffnenPflicht false = true := by decide

/-- § 16: Darf der Hausbesorger einen anderen Beruf ausüben? Ja, wenn nichts anderes schriftlich vereinbart ist. -/
def andererBerufErlaubt (schriftlichAnderesVereinbart : Bool) : Bool := !schriftlichAnderesVereinbart

/-- **Beispiel:** Eine nur mündliche Abrede sperrt nicht; das Modell nimmt nur die schriftliche als Sperre. -/
theorem nebenberuf_beispiele : andererBerufErlaubt false = true ∧ andererBerufErlaubt true = false := by decide

/-! ## Sicherstellung und Ablöse (§§ 26, 27) -/

/-- § 26 Abs 1: Darf der Hauseigentümer diese Sicherstellung verlangen? Ohne Inkasso nie; mit Inkasso nur bis zum anvertrauten
    Betrag in vinkulierten Wertpapieren oder Einlagebüchern. Ob eine **niedrigere** als die ‚entsprechende‘ Summe verlangt werden
    darf, lässt das Modell `offen`. -/
def sicherstellungZulaessig (mitMietzinsinkassoBetraut : Bool) (betragCent anvertrautCent : Nat)
    (vinkuliertOderEinlagebuch : Bool) : Wertung :=
  if !mitMietzinsinkassoBetraut || !vinkuliertOderEinlagebuch || anvertrautCent < betragCent then .nein
  else if betragCent = anvertrautCent then .ja
  else .offen

/-- § 26 Abs 2: Was entgegen Abs 1 geleistet wurde, kann jederzeit zurückgefordert werden. -/
def rueckforderbar (zulaessig : Wertung) : Wertung := zulaessig.nicht

/-- **Satz (ohne Inkasso nie):** Ohne Betrauung mit der Mietzinseinhebung ist jede Sicherstellung unzulässig und rückforderbar. -/
theorem sicherstellung_ohne_inkasso (b a : Nat) (v : Bool) :
    sicherstellungZulaessig false b a v = .nein ∧ rueckforderbar (sicherstellungZulaessig false b a v) = .ja := by
  unfold sicherstellungZulaessig rueckforderbar
  simp [Wertung.nicht]

example : rueckforderbar (sicherstellungZulaessig false 50000 20000 true) = .ja :=
  (sicherstellung_ohne_inkasso 50000 20000 true).2

/-- **Beispiele (§ 26):** Mit Inkasso in Höhe des anvertrauten Betrags zulässig, ein Cent mehr nicht, in Bargeld nicht, weniger
    offen. -/
theorem hbg_sicherstellung_grenzen :
    sicherstellungZulaessig true 100000 100000 true = .ja ∧ sicherstellungZulaessig true 100001 100000 true = .nein ∧
    sicherstellungZulaessig true 100000 100000 false = .nein ∧ sicherstellungZulaessig true 99999 100000 true = .offen ∧
    rueckforderbar (sicherstellungZulaessig true 100001 100000 true) = .ja := by decide

/-- § 27: Ist eine Vereinbarung über eine Leistung für die Überlassung eines Hausbesorgerpostens wirksam? Nie; wer die Leistung
    erbringt, ist unerheblich („jemand … sonst jemandem“). Das Modell beantwortet nur diese Klausel: `false` bedeutet
    rechtsunwirksam. -/
def abloeseWirksam (leistungFuerUeberlassung : Bool) : Option Bool :=
  if leistungFuerUeberlassung then some false else none

/-- **Beispiel:** Die Ablöse ist unwirksam; andere Vereinbarungen regelt § 27 nicht. -/
theorem abloese_beispiele : abloeseWirksam true = some false ∧ abloeseWirksam false = none := by decide

/-! ## Zeugnis (§ 25) -/

/-- Angaben, die in ein Zeugnis aufgenommen werden könnten. -/
inductive Zeugnisangabe where
  | dauerDerDienstleistung
  | artDerDienstleistung
  | sonstige
  deriving DecidableEq, Repr

/-- § 25: Darf das Zeugnis die Angabe enthalten? Nur Dauer und Art der Dienstleistung („Andere Angaben darf das Zeugnis nicht
    enthalten.“). -/
def zeugnisAngabeErlaubt : Zeugnisangabe → Bool
  | .dauerDerDienstleistung | .artDerDienstleistung => true
  | .sonstige => false

/-- **Beispiele (§ 25):** Dauer und Art ja, anderes nicht. -/
theorem zeugnis_beispiele :
    zeugnisAngabeErlaubt .dauerDerDienstleistung = true ∧ zeugnisAngabeErlaubt .artDerDienstleistung = true ∧
    zeugnisAngabeErlaubt .sonstige = false := by decide

/-! ## Zwingende Vorschriften (§ 28) -/

/-- Die Bestimmungen, nach denen § 28 gefragt werden kann. -/
inductive Bestimmung where
  | p4abs3 | p6 | p7 | p8 | p10 | p13 | p14 | p15 | p16 | p17abs1 | p17abs2 | p17abs3 | p18 | p19 | p20 | p21 | p22
  | p23 | p24 | p25 | p26
  deriving DecidableEq, Repr

/-- § 28: Sind die Rechte des Hausbesorgers aus der Bestimmung unabdingbar? `dienstwohnungVerzichtet` meint den schriftlichen
    Verzicht nach § 13 Abs 5. `false` heißt nur: § 28 nennt sie nicht. -/
def nennt28 (b : Bestimmung) (dienstwohnungVerzichtet : Bool) : Bool :=
  match b with
  | .p4abs3 | .p7 | .p8 | .p10 | .p14 | .p15 | .p17abs2 | .p18 | .p19 | .p21 | .p23 | .p24 | .p25 | .p26 => true
  | .p13 => !dienstwohnungVerzichtet
  | _ => false

/-- **Satz (§ 20, § 22, § 16 fehlen):** § 28 nennt die Entlassungsgründe, das Verfahren der Kündigung und den Nebenberuf nicht,
    wohl aber den Austritt; die Dienstwohnung nur ohne Verzicht. -/
theorem zwingend_grenzen :
    nennt28 .p20 false = false ∧ nennt28 .p22 false = false ∧ nennt28 .p16 false = false ∧ nennt28 .p6 false = false ∧
    nennt28 .p21 false = true ∧ nennt28 .p17abs2 false = true ∧ nennt28 .p17abs1 false = false ∧ nennt28 .p17abs3 false = false ∧
    nennt28 .p13 false = true ∧ nennt28 .p13 true = false ∧ nennt28 .p23 false = true ∧ nennt28 .p26 false = true := by decide

/-! ## Dienstwohnung (§§ 13, 30) -/

/-- Was die Dienstwohnung nach § 30 mindestens haben muss. -/
inductive Ausstattung where
  /-- § 13 Abs 1: Zimmer, Küche, Vorraum, Klosett und Badegelegenheit. -/
  | nachParagraph13
  /-- § 30 Abs 3: mindestens ein Wohn- und ein Kochraum. -/
  | wohnUndKochraum
  /-- Am Stichtag selbst: der Text sagt „nach“. Am 1. Juli 1970 ist offen, ob über Wohn- und Kochraum hinaus § 13 Abs 1 gilt
      (§ 30 Abs 3 greift jedenfalls); am 1. April 1957, ob § 30 Abs 3 greift. -/
  | offen
  /-- § 30 Abs 2 und 3 greifen nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 30 Abs 2 und 3: Mindestausstattung nach dem Tag der Baubewilligung; `postenNeuGeschaffen`: Tag, an dem in dem Gebäude ein
    Hausbesorgerposten neu geschaffen wurde. -/
def mindestausstattung (baubewilligung : Datum) (postenNeuGeschaffen : Option Datum) : Ausstattung :=
  if Datum.lt ⟨1970, 7, 1⟩ baubewilligung then .nachParagraph13
  else if baubewilligung = ⟨1970, 7, 1⟩ then .offen
  else if Datum.lt ⟨1957, 4, 1⟩ baubewilligung ∨
      (postenNeuGeschaffen.map (fun d => Datum.lt ⟨1957, 4, 1⟩ d)) = some true then .wohnUndKochraum
  else if baubewilligung = ⟨1957, 4, 1⟩ ∨ postenNeuGeschaffen = some ⟨1957, 4, 1⟩ then .offen
  else .nichtGeregelt

set_option maxRecDepth 20000 in
/-- **Beispiele (Grenzen beider Stichtage):** Nach dem 1. Juli 1970 die volle Ausstattung, am Tag selbst offen; nach dem
    1. April 1957 Wohn- und Kochraum, am Tag offen, davor nur bei später geschaffenem Posten. -/
theorem ausstattung_grenzen :
    mindestausstattung ⟨1970, 7, 2⟩ none = .nachParagraph13 ∧ mindestausstattung ⟨1970, 7, 1⟩ none = .offen ∧
    mindestausstattung ⟨1970, 6, 30⟩ none = .wohnUndKochraum ∧ mindestausstattung ⟨1957, 4, 2⟩ none = .wohnUndKochraum ∧
    mindestausstattung ⟨1957, 4, 1⟩ none = .offen ∧ mindestausstattung ⟨1957, 3, 31⟩ none = .nichtGeregelt ∧
    mindestausstattung ⟨1950, 1, 1⟩ (some ⟨1960, 1, 1⟩) = .wohnUndKochraum := by decide

/-- § 13 Abs 3: Strompauschale im Monat: die Kosten von 16 kWh (Preis in Cent je kWh). -/
def stromPauschaleCent (preisJeKwhCent : Nat) : Nat := 16 * preisJeKwhCent

/-- § 13 Abs 4 Satz 1: Kann der Hauseigentümer die Änderung untersagen? `nein`, wenn keine baubehördliche Bewilligung nötig ist,
    die Änderung einem wichtigen Interesse dient und nichts schädigt. Sonst sagt die Bestimmung nichts (`offen`). -/
def aenderungUntersagbar (bewilligungNoetig : Bool) (wichtigesInteresse schaedigt : Wertung) : Wertung :=
  match Wertung.und (Wertung.ofBool (!bewilligungNoetig)) (Wertung.und wichtigesInteresse schaedigt.nicht) with
  | .ja => .nein
  | _ => .offen

/-- § 13 Abs 4 Satz 3: Muss nach Beendigung der frühere Zustand hergestellt werden? Nicht, wenn ein Einverständnis über die
    Belassung erzielt wurde. -/
def rueckbauPflicht (einverstaendnisUeberBelassung : Bool) : Bool := !einverstaendnisUeberBelassung

/-- **Beispiele (§ 13 Abs 3 und 4):** 16 kWh zu je 30 Cent sind 480 Cent; die Änderung mit wichtigem Interesse ohne Schaden und
    ohne Bewilligungspflicht kann nicht untersagt werden, sonst offen. -/
theorem wohnung_beispiele :
    stromPauschaleCent 30 = 480 ∧ aenderungUntersagbar false .ja .nein = .nein ∧ aenderungUntersagbar true .ja .nein = .offen ∧
    aenderungUntersagbar false .ja .ja = .offen ∧ aenderungUntersagbar false .offen .nein = .offen ∧
    rueckbauPflicht false = true ∧ rueckbauPflicht true = false := by decide

end AustrianLawLean.HbG.Pflichten
