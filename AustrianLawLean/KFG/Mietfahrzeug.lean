import AustrianLawLean.KFG.Lenkerauskunft

/-!
# Mieter von Kraftfahrzeugen: Pflichtenverteilung und Lenkerauskunft (§ 103a KFG, § 103 Abs 1 Z 4 und 5)

Fassung: RIS, geltende Fassung am 6. Dezember 2026. KFG 1967 § 103a (`NOR40034359`, unverändert seit
14. August 2002; die Abfrage mit Datum 1. Juli 2027 liefert dieselbe Dokumentnummer), § 103
(`NOR40253991`).

Zitate:
* **§ 103a Abs 1 KFG:** „Bei der Vermietung eines Fahrzeuges ohne Beistellung eines Lenkers 1. ist der
  Mieter hinsichtlich des § 45 Abs. 2, des § 56 Abs. 1 und des § 57a Abs. 5 dem Zulassungsbesitzer
  gleichgestellt, hinsichtlich des § 33 Abs. 2 FSG und des § 102 Abs. 1 zweiter Satz, Abs. 7 und 8
  tritt er an dessen Stelle; 2. hat der Mieter die im § 57a Abs. 1 und im § 103 Abs. 1 Z 1
  hinsichtlich des Zustandes des Fahrzeuges angeführten Pflichten neben dem Zulassungsbesitzer zu
  erfüllen; die Erfüllung der Pflichten durch einen Verpflichteten befreit den anderen; 3. hat der
  Mieter die im § 103 Abs. 1 Z 1 hinsichtlich des Zustandes der Ladung und der zu erfüllenden
  Auflagen, Z 2 und 3, Abs. 2, 3, 4, 5a und 6 und § 104 Abs. 3 angeführten Pflichten anstelle des
  Zulassungsbesitzers zu erfüllen.“
* **§ 103a Abs 2 KFG:** „§ 103 Abs. 2 gilt sinngemäß für die Erteilung der Auskunft hinsichtlich der
  Person eines Mieters gemäß Abs. 1. Im Falle der Miete aus einem anderen EU-Mitgliedstaat ist eine
  Anfrage gemäß § 103 Abs. 2 direkt an den Mieter zu richten.“
* **§ 103a Abs 3 und 4 KFG:** „§ 103 Abs. 9 gilt hinsichtlich eines Mieters gemäß Abs. 1 sinngemäß.“
  und „Die Abs. 1 bis 3 kommen nicht zur Anwendung bei Mietverträgen nach § 103 Abs. 1 Z 4 lit. c.“
* **§ 103 Abs 1 Z 4 KFG** (Auszug): „4. darf Omnibusse ohne Bereitstellung eines Lenkers nur an
  Personen vermieten, die a) nachweisen, daß sie Inhaber einer von einer österreichischen oder
  ausländischen Behörde ausgestellten Omnibus-Personenkraftverkehrskonzession sind und entweder aa)
  eine Bestätigung der Gewerbebehörde vorlegen, wonach durch die Anmietung die in der Konzession
  festgelegte Anzahl der Kraftfahrzeuge nicht überschritten wird oder bb) nachweisen, daß die
  Anmietung dem vorübergehenden Ersatz für ein gleichartiges ausgefallenes Fahrzeug dient, oder b)
  anhand ihrer Gewerbeberechtigung nachweisen, daß sie zum Personenwerkverkehr (§ 32 Abs. 4 GewO 1994)
  berechtigt sind, oder c) glaubhaft nachweisen, daß der Omnibus für eine unentgeltliche private
  Personenbeförderung benötigt wird; hierbei sind der Zweck, die Dauer und der Abfahrts- und Zielort
  dieser Personenbeförderung im Mietvertrag genau zu bezeichnen; oder d) nachweisen, dass sie
  Fahrschulbesitzer sind und den Omnibus für Schul- oder Prüfungsfahrten zum Erwerb einer
  Lenkberechtigung benötigen;“
* **§ 103 Abs 1 Z 5 KFG** (Auszug): „5. darf Lastkraftwagen und Sattelzugfahrzeuge nur an Personen
  vermieten, die a) nachweisen, dass sie Inhaber einer von einer österreichischen oder ausländischen
  Behörde ausgestellten Güterbeförderungskonzession sind und entweder aa) eine Bestätigung der
  Gewerbebehörde vorlegen, wonach durch die Anmietung die in der Konzession festgelegte Anzahl der
  Kraftfahrzeuge nicht überschritten wird oder bb) nachweisen, dass die Anmietung dem vorübergehenden
  Ersatz für ein gleichartiges ausgefallenes Fahrzeug dient, oder b) anhand ihrer Gewerbeberechtigung
  nachweisen, dass sie zum Werkverkehr mit Gütern (§ 32 Abs. 3 GewO 1994) berechtigt sind, oder c)
  nachweisen, dass sie das Fahrzeug für eine Güterbeförderung im Rahmen ihres land- oder
  forstwirtschaftlichen Betriebes benötigen, oder d) glaubhaft nachweisen, dass das Kraftfahrzeug für
  eine unentgeltliche private Güterbeförderung benötigt wird; […] oder e) anhand ihrer
  Gewerbeberechtigung nachweisen, dass sie zur Ausübung des Güterbefördergewerbes mit
  Kraftfahrzeugen des Straßenverkehrs oder solchen mit Anhängern, bei denen die Summe der
  höchstzulässigen Gesamtgewichte insgesamt 3 500 kg nicht übersteigt, berechtigt sind, oder f)
  nachweisen, dass sie Fahrschulbesitzer sind und den Lastkraftwagen oder das Sattelzugfahrzeug für
  Schul- oder Prüfungsfahrten zum Erwerb einer Lenkberechtigung benötigen.“
* **§ 103 Abs 2 Satz 2 KFG:** siehe `KFG/Lenkerauskunft`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §103a" --gericht Vwgh --text` (40 Treffer, die zehn neuesten
Rechtssätze gelesen; die Liste ist nach Datum geordnet, zwischen 2006 und 2023 steht kein weiterer
Rechtssatz zur Auskunft des Mieters). Wortlaut:
* **Der Mieter erfüllt die Auskunftspflicht anstelle des Zulassungsbesitzers** (VwGH 2005/02/0145,
  27. Jänner 2006, `ECLI:AT:VWGH:2006:2005020145.X01`): »Da der Mieter eines Fahrzeuges die in § 103
  Abs. 2 KFG 1967 angeführten Pflichten anstelle des Zulassungsbesitzers zu erfüllen hat (§ 103a Abs.
  1 Z. 3 KFG 1967), gelten auch die Vorschriften in Hinsicht auf die Benennung einer Person, die die
  Auskunft erteilen kann, und deren Auskunftspflicht (vgl. § 103 Abs. 2 zweiter Satz KFG 1967)
  sinngemäß.« Das ist im Wortlaut von Z 3 und § 103a Abs 2 enthalten (Bestätigung, keine Spannung).
* **Offenlassen genügt nicht** (VwGH 90/03/0164, 19. Juni 1991, `ECLI:AT:VWGH:1991:1990030164.X01`): »Läßt der Zulassungsbesitzer bei Bekanntgabe des Fahrzeugmieters ausdrücklich offen, ob die
  Vermietung mit oder ohne Lenkerbeistellung erfolgt ist, so genügt er nicht der Auskunftspflicht gem
  § 103 Abs 2 KFG, weil die Behörde damit nicht im Klaren ist, wen die Auskunftspflicht gem § 103
  Abs 2 iVm § 103 a Abs 1 Z 3 KFG nun tatsächlich trifft.« Der Wortlaut sagt dazu nichts; der Satz
  konkretisiert, was „die Person benennen“ bedeutet (`genuegt`). Eine Präzisierung, keine Spannung.
* **Die bloße Nennung des Mieters genügt (VwGH 90/03/0164, 19. Juni 1991,
  `ECLI:AT:VWGH:1991:1990030164.X03`):** »Ein Zulassungsbesitzer, der ein Fahrzeug vermietet, kommt der
  Auskunftspflicht nach § 103 Abs 2 KFG nach, wenn er bei der Vermietung mit Lenkerbeistellung die Person
  angibt, die das Fahrzeug zu dem in der Anfrage angeführten Zeitpunkt gelenkt hat, oder, wenn er bei der
  Vermietung ohne Lenkerbeistellung den Mieter nennt. Aus der Auskunft, das Fahrzeug zum fraglichen Zeitpunkt
  an eine namentlich genannte Person vermietet zu haben, muß demnach geschlossen werden, daß das Fahrzeug ohne
  Beistellung eines Lenkers vermietet war.« Wer also nur sagt, an wen er vermietet hat, ohne etwas zum Lenker
  zu sagen, nennt den Mieter und genügt (`nenntNurMieter`); nur das **ausdrückliche** Offenlassen (Rechtssatz
  X01) genügt nicht. Ergänzung des Wortlauts („hinsichtlich der Person eines Mieters“), keine Spannung.
* **Der Zulassungsbesitzer bleibt für den Zustand verantwortlich** (VwGH Ra 2025/02/0190, 12. November
  2025, `ECLI:AT:VWGH:2025:RA2025020190.L01`): »Da in § 103a Abs. 1 Z 2 KFG lediglich eine zusätzliche
  Verantwortlichkeit des Mieters normiert wurde (vgl. demgegenüber § 103a Abs. 1 Z 3 KFG, wonach der
  Mieter näher genannte Pflichten anstelle des Zulassungsbesitzers zu erfüllen hat), bleibt im
  Hinblick auf den Zustand des Fahrzeuges jene des Zulassungsbesitzers auch über den Zeitraum der
  Vermietung des Fahrzeuges aufrecht«. Das folgt dem Wortlaut („neben“ gegen „anstelle“).
* **Als Mieter gehandelt** (VwGH 92/03/0228, 24. Februar 1993, `ECLI:AT:VWGH:1993:1992030228.X01`): »Wesentliches Tatbestandsmerkmal bei Nichterfüllung der dem Mieter gemäß § 103a Abs 1 Z 3 KFG im
  Zusammenhalt mit § 103 Abs 2 KFG zukommenden Pflichten iSd § 44a Z 1 und Z 2 VStG ist, daß der
  Täter als Mieter gehandelt hat« (Spruch der Bestrafung, nicht modelliert).
* **Leasing** (VwGH 2001/02/0146, 24. August 2001, `ECLI:AT:VWGH:2001:2001020146.X02`): Die Ansicht,
  nur der Leasingnehmer habe Verfügungsgewalt und den Leasinggeber treffe keine Verantwortlichkeit nach
  § 103 KFG, sei unzutreffend; der VwGH verweist auf § 103a Abs 1 Z 2 (nicht modelliert).

Zur Frage, ob der Autovermieter als Zulassungsbesitzer bei der Maut haftet, siehe
`BStMG/Mautschuldner`.

## Befunde

* **Wer bei der Miete ohne Lenker was erfüllt (`traeger_beispiele`, `ohne_miete_immer_zb`):** Bei der
  Vermietung ohne Beistellung eines Lenkers erfüllt der Mieter die Pflichten nach Z 3 anstelle des
  Zulassungsbesitzers, darunter die Lenkerauskunft nach § 103 Abs 2; für den Zustand des Fahrzeuges
  sind beide verantwortlich, und die Erfüllung durch einen befreit den anderen
  (`zustand_erfuellung_befreit`). Ohne Miete, mit Beistellung eines Lenkers oder bei der
  Omnibusmiete für eine unentgeltliche private Personenbeförderung (Abs 4) bleibt alles beim
  Zulassungsbesitzer.
* **Die Auskunft des Vermieters (`auskunft_beispiele`, `offenlassen_genuegt_nie`):** Der
  Zulassungsbesitzer (Autovermieter) genügt seiner Auskunftspflicht, wenn er den Lenker oder den
  Mieter ohne Lenkerbeistellung richtig benennt (auch durch die bloße Angabe, an wen er vermietet hat);
  wer ausdrücklich offenlässt, ob mit oder ohne Lenker vermietet wurde, genügt nie. Nennt er den Mieter, trifft ihn danach die Pflicht (`folge_beispiele`).
* **Miete aus dem EU-Ausland (`anfrage_beispiele`):** Die Anfrage geht direkt an den Mieter.
* **Vermieten nur an Berechtigte (`lkw_beispiele`, `omnibus_beispiele`):** Lastkraftwagen und
  Sattelzugfahrzeuge nur gegen einen der Nachweise der Z 5, Omnibusse gegen einen der Z 4; nur der
  Nachweis nach Z 4 lit c (unentgeltliche private Personenbeförderung) nimmt die Miete aus § 103a aus
  (`omnibus_privat_ausnahme`).

**Annahmen:** (1) Ob ohne Lenker vermietet wurde, ob die Angabe richtig ist und wer Mieter ist, sind
Parameter. (2) „Hinsichtlich der Person eines Mieters“ (Abs 2 Satz 1) liest das Modell als: Der
Zulassungsbesitzer nennt den Mieter; diese Lesart folgt VwGH 90/03/0164. (3) Wo Z 1 den Mieter dem
Zulassungsbesitzer „gleichstellt“, sagen weder der Wortlaut noch die gelesene Rechtsprechung, ob auch
der Zulassungsbesitzer weiter verpflichtet bleibt; das Modell sagt dazu `none`.

## Nicht modelliert

* @nicht-modelliert 10011384/p103a/abs3: Vertretung des Mieters nach § 103 Abs 9.
* Die einzelnen Pflichten der Z 1 bis 3 (Inhalt von § 45 Abs 2, § 56 Abs 1, § 57a, § 102, § 103 Abs 1
  Z 1 bis 3, § 104 Abs 3), die sinngemäße Geltung von § 103 Abs 9 (Abs 3), die Anfrage der Behörde an den
  Mieter und deren Frist, die Haftung nach Strafen (siehe `KFG/Strafen`), Tatort und Spruch
  (`VStG/Verjaehrung`), das Leasing, zivilrechtliche Rückgriffsrechte des Vermieters gegen den Mieter.
* Gewerberechtliche Voraussetzungen der Vermietung (§ 103 Abs 1 Z 4 und 5 nur als Liste der Nachweise),
  Mietverträge ohne Zulassung im Inland (siehe `KFG/Zulassungsstelle` zum Standort bei Miete aus dem
  EU-Ausland).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 103, 103a KFG, VwGH 90/03/0164 (X01, X03), 92/03/0228, Ra 2025/02/0190, 2005/02/0145 | `offenlassen_genuegt_nie`, `nur_mieter_genuegt`, `auskunft_verdraengt_zustand_nicht`, `mieter_wie_zulassungsbesitzer`

namespace AustrianLawLean.KFG.Mietfahrzeug

/-! ## Wer welche Pflicht erfüllt (§ 103a Abs 1) -/

/-- Die Pflichten, die § 103a Abs 1 nennt (und eine, die er nicht nennt). -/
inductive Pflicht where
  /-- Z 1, gleichgestellt: § 45 Abs 2. -/
  | par45Abs2
  /-- Z 1, gleichgestellt: § 56 Abs 1. -/
  | par56Abs1
  /-- Z 1, gleichgestellt: § 57a Abs 5. -/
  | par57aAbs5
  /-- Z 1, tritt an die Stelle: § 33 Abs 2 FSG. -/
  | par33Abs2FSG
  /-- Z 1, tritt an die Stelle: § 102 Abs 1 zweiter Satz. -/
  | par102Abs1Satz2
  /-- Z 1, tritt an die Stelle: § 102 Abs 7. -/
  | par102Abs7
  /-- Z 1, tritt an die Stelle: § 102 Abs 8. -/
  | par102Abs8
  /-- Z 2, neben dem Zulassungsbesitzer: § 57a Abs 1. -/
  | par57aAbs1
  /-- Z 2, neben dem Zulassungsbesitzer: § 103 Abs 1 Z 1, Zustand des Fahrzeuges. -/
  | par103Abs1Z1Zustand
  /-- Z 3, anstelle: § 103 Abs 1 Z 1, Zustand der Ladung und zu erfüllende Auflagen. -/
  | par103Abs1Z1LadungAuflagen
  /-- Z 3, anstelle: § 103 Abs 1 Z 2. -/
  | par103Abs1Z2
  /-- Z 3, anstelle: § 103 Abs 1 Z 3 (Überlassen des Lenkens). -/
  | par103Abs1Z3
  /-- Z 3, anstelle: § 103 Abs 2 (Lenkerauskunft). -/
  | par103Abs2
  /-- Z 3, anstelle: § 103 Abs 3. -/
  | par103Abs3
  /-- Z 3, anstelle: § 103 Abs 4. -/
  | par103Abs4
  /-- Z 3, anstelle: § 103 Abs 5a. -/
  | par103Abs5a
  /-- Z 3, anstelle: § 103 Abs 6. -/
  | par103Abs6
  /-- Z 3, anstelle: § 104 Abs 3. -/
  | par104Abs3
  /-- Nicht in § 103a genannt, etwa § 103 Abs 1 Z 4 und 5 (Beschränkungen beim Vermieten): trifft den
      Vermieter. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Wer die Pflicht bei der Miete ohne Lenker hat. -/
inductive Traeger where
  /-- Nur der Zulassungsbesitzer. -/
  | zulassungsbesitzer
  /-- Nur der Mieter („anstelle“, Z 3 und zweiter Teil von Z 1). -/
  | mieter
  /-- Beide; die Erfüllung durch einen befreit den anderen (Z 2). -/
  | beide
  /-- Der Mieter ist dem Zulassungsbesitzer gleichgestellt (erster Teil von Z 1). -/
  | mieterGleichgestellt
  deriving DecidableEq, Repr

/-- § 103a Abs 1 Z 1 bis 3 KFG: Träger der Pflicht, wenn ohne Lenker vermietet wird.
    * @key 10011384/p103a/abs1/satz1
    * @key 10011384/p103a/abs1/z1
    * @key 10011384/p103a/abs1/z2
    * @key 10011384/p103a/abs1/z3 -/
def traegerBeiMiete : Pflicht → Traeger
  | .par45Abs2 | .par56Abs1 | .par57aAbs5 => .mieterGleichgestellt
  | .par33Abs2FSG | .par102Abs1Satz2 | .par102Abs7 | .par102Abs8 => .mieter
  | .par57aAbs1 | .par103Abs1Z1Zustand => .beide
  | .par103Abs1Z1LadungAuflagen | .par103Abs1Z2 | .par103Abs1Z3 | .par103Abs2 | .par103Abs3
  | .par103Abs4 | .par103Abs5a | .par103Abs6 | .par104Abs3 => .mieter
  | .nichtGenannt => .zulassungsbesitzer

/-- § 103a Abs 1 und 4 KFG: Träger der Pflicht. Die Regeln des Abs 1 gelten nur bei der Vermietung ohne
    Beistellung eines Lenkers und nicht bei Mietverträgen nach § 103 Abs 1 Z 4 lit c (Abs 4); sonst bleibt
    der Zulassungsbesitzer allein Träger. -/
def traeger (p : Pflicht) (ohneLenker ausnahmeAbs4 : Bool) : Traeger :=
  if ohneLenker && !ausnahmeAbs4 then traegerBeiMiete p else .zulassungsbesitzer

/-- Befund: Ohne Miete ohne Lenker oder bei Ausnahme nach Abs 4 bleibt jede Pflicht beim
    Zulassungsbesitzer. -/
theorem ohne_miete_immer_zb (p : Pflicht) (o a : Bool) (h : o = false ∨ a = true) :
    traeger p o a = .zulassungsbesitzer := by
  rcases h with h | h <;> simp [traeger, h]

/-- Beispiele: Lenkerauskunft beim Mieter; Zustand bei beiden; ohne Miete beim Zulassungsbesitzer. -/
theorem traeger_beispiele :
    traeger .par103Abs2 true false = .mieter ∧
    traeger .par103Abs1Z1Zustand true false = .beide ∧
    traeger .par57aAbs1 true false = .beide ∧
    traeger .par45Abs2 true false = .mieterGleichgestellt ∧
    traeger .par102Abs7 true false = .mieter ∧
    traeger .nichtGenannt true false = .zulassungsbesitzer ∧
    traeger .par103Abs2 false false = .zulassungsbesitzer ∧
    traeger .par103Abs2 true true = .zulassungsbesitzer := by
  decide

/-- Bleibt der Zulassungsbesitzer neben dem Träger weiter verpflichtet? `none`: Das sagt weder der
    Wortlaut noch die gelesene Rechtsprechung (Gleichstellung nach Z 1). -/
def zulassungsbesitzerBleibtPflichtig : Traeger → Option Bool
  | .zulassungsbesitzer => some true
  | .beide => some true
  | .mieter => some false
  | .mieterGleichgestellt => none

/-- Befund: Bei der Auskunft nach § 103 Abs 2 verdrängt der Mieter den Zulassungsbesitzer, beim Zustand
    des Fahrzeuges nicht (VwGH Ra 2025/02/0190). -/
theorem auskunft_verdraengt_zustand_nicht :
    zulassungsbesitzerBleibtPflichtig (traeger .par103Abs2 true false) = some false ∧
    zulassungsbesitzerBleibtPflichtig (traeger .par103Abs1Z1Zustand true false) = some true ∧
    zulassungsbesitzerBleibtPflichtig (traeger .par45Abs2 true false) = none := by
  decide

/-- § 103a Abs 1 Z 2 Halbsatz 2 KFG: Ist die Pflicht erfüllt, wenn der Zulassungsbesitzer und der Mieter
    sie je (nicht) erfüllt haben? Bei der gemeinsamen Pflicht genügt einer. -/
def erfuellt (t : Traeger) (zb mieter : Bool) : Option Bool :=
  match t with
  | .zulassungsbesitzer => some zb
  | .mieter => some mieter
  | .beide => some (zb || mieter)
  | .mieterGleichgestellt => none

/-- Befund: Bei der gemeinsamen Pflicht befreit die Erfüllung durch einen den anderen; bei der
    Pflicht „anstelle“ nützt die Erfüllung durch den Zulassungsbesitzer nichts. -/
theorem zustand_erfuellung_befreit :
    erfuellt .beide true false = some true ∧ erfuellt .beide false true = some true ∧
    erfuellt .beide false false = some false ∧ erfuellt .mieter true false = some false ∧
    erfuellt .mieter false true = some true := by
  decide

/-! ## Vermietung nach § 103 Abs 1 Z 4 und 5 -/

/-- Nachweise der Mieter eines Lastkraftwagens oder Sattelzugfahrzeuges (Z 5 lit a bis f). -/
inductive LkwNachweis where
  /-- lit a sublit aa: Güterbeförderungskonzession und Bestätigung der Gewerbebehörde. -/
  | konzessionMitBestaetigung
  /-- lit a sublit bb: Güterbeförderungskonzession und vorübergehender Ersatz. -/
  | konzessionErsatz
  /-- lit b: Werkverkehr mit Gütern. -/
  | werkverkehr
  /-- lit c: Land- oder forstwirtschaftlicher Betrieb. -/
  | landOderForst
  /-- lit d: Glaubhaft unentgeltliche private Güterbeförderung (Vertragsangaben nötig). -/
  | privatUnentgeltlich
  /-- lit e: Güterbefördergewerbe bis 3 500 kg. -/
  | gueterbefoerdergewerbeLeicht
  /-- lit f: Fahrschulbesitzer. -/
  | fahrschule
  deriving DecidableEq, Repr

/-- § 103 Abs 1 Z 5 KFG: Darf der Lastkraftwagen vermietet werden? Nur gegen einen der Nachweise.
    * @key 10011384/p103/abs1/z5/satz1
    * @key 10011384/p103/abs1/z5/lita/satz1
    * @key 10011384/p103/abs1/z5/lita/litaa
    * @key 10011384/p103/abs1/z5/lita/litbb
    * @key 10011384/p103/abs1/z5/litb
    * @key 10011384/p103/abs1/z5/litc
    * @key 10011384/p103/abs1/z5/litd
    * @key 10011384/p103/abs1/z5/lite
    * @key 10011384/p103/abs1/z5/litf -/
def lkwVermietungErlaubt (nachweise : List LkwNachweis) : Bool := !nachweise.isEmpty

/-- Nachweise der Mieter eines Omnibusses (Z 4 lit a bis d). -/
inductive OmnibusNachweis where
  /-- lit a sublit aa: Konzession und Bestätigung der Gewerbebehörde. -/
  | konzessionMitBestaetigung
  /-- lit a sublit bb: Konzession und vorübergehender Ersatz. -/
  | konzessionErsatz
  /-- lit b: Personenwerkverkehr. -/
  | personenwerkverkehr
  /-- lit c: Unentgeltliche private Personenbeförderung (Zweck, Dauer, Abfahrts- und Zielort im Vertrag). -/
  | privatUnentgeltlich
  /-- lit d: Fahrschulbesitzer. -/
  | fahrschule
  deriving DecidableEq, Repr

/-- § 103 Abs 1 Z 4 KFG: Darf der Omnibus vermietet werden? Nur gegen einen der Nachweise.
    * @key 10011384/p103/abs1/z4/satz1
    * @key 10011384/p103/abs1/z4/lita/satz1
    * @key 10011384/p103/abs1/z4/lita/litaa
    * @key 10011384/p103/abs1/z4/lita/litbb
    * @key 10011384/p103/abs1/z4/litb
    * @key 10011384/p103/abs1/z4/litc
    * @key 10011384/p103/abs1/z4/litd -/
def omnibusVermietungErlaubt (nachweise : List OmnibusNachweis) : Bool := !nachweise.isEmpty

/-- § 103a Abs 4 KFG: Die Regeln der Abs 1 bis 3 gelten nicht bei Mietverträgen nach Z 4 lit c, also dem
    Nachweis der unentgeltlichen privaten Personenbeförderung.
    * @key 10011384/p103a/abs4 -/
def ausnahmeAbs4 (n : OmnibusNachweis) : Bool := decide (n = .privatUnentgeltlich)

/-- Beispiele für Z 5: Ein Nachweis genügt, kein Nachweis nicht. -/
theorem lkw_beispiele :
    lkwVermietungErlaubt [.landOderForst] = true ∧ lkwVermietungErlaubt [] = false ∧
    lkwVermietungErlaubt [.fahrschule, .werkverkehr] = true := by
  decide

/-- Beispiele für Z 4. -/
theorem omnibus_beispiele :
    omnibusVermietungErlaubt [.personenwerkverkehr] = true ∧ omnibusVermietungErlaubt [] = false := by
  decide

/-- Befund: Nur die Omnibusmiete für eine unentgeltliche private Personenbeförderung nimmt die Miete
    aus § 103a aus; dann bleibt die Lenkerauskunft beim Zulassungsbesitzer. -/
theorem omnibus_privat_ausnahme (n : OmnibusNachweis) :
    (ausnahmeAbs4 n = true ↔ n = .privatUnentgeltlich) ∧
    traeger .par103Abs2 true (ausnahmeAbs4 .privatUnentgeltlich) = .zulassungsbesitzer ∧
    traeger .par103Abs2 true (ausnahmeAbs4 .fahrschule) = .mieter := by
  refine ⟨by simp [ausnahmeAbs4], ?_, ?_⟩ <;> decide

/-! ## Die Auskunft des Vermieters (§ 103a Abs 2 und § 103 Abs 2) -/

/-- Die Vermietung, soweit für die Auskunft wichtig. -/
structure Vermietung where
  /-- Es wurde ohne Beistellung eines Lenkers vermietet. -/
  ohneLenker : Bool
  /-- Mietvertrag nach § 103 Abs 1 Z 4 lit c (Abs 4). -/
  ausnahmeAbs4 : Bool := false
  /-- Miete aus einem anderen EU-Mitgliedstaat. -/
  ausAnderemEuStaat : Bool := false
  deriving DecidableEq, Repr

/-- Gilt die Regelung des § 103a (der Mieter ist beteiligt)? -/
def Vermietung.mieterfall (v : Vermietung) : Bool := v.ohneLenker && !v.ausnahmeAbs4

/-- Wohin die Anfrage der Behörde geht. -/
inductive Adressat where
  | zulassungsbesitzer
  | mieter
  deriving DecidableEq, Repr

/-- § 103a Abs 2 Satz 2 KFG: Bei der Miete aus einem anderen EU-Mitgliedstaat geht die Anfrage direkt an
    den Mieter; sonst an den Zulassungsbesitzer.
    * @key 10011384/p103a/abs2/satz1
    * @key 10011384/p103a/abs2/satz2 -/
def anfrageAn (v : Vermietung) : Adressat :=
  if v.mieterfall && v.ausAnderemEuStaat then .mieter else .zulassungsbesitzer

/-- Beispiele: alle Ausgänge. -/
theorem anfrage_beispiele :
    anfrageAn { ohneLenker := true, ausAnderemEuStaat := true } = .mieter ∧
    anfrageAn { ohneLenker := true } = .zulassungsbesitzer ∧
    anfrageAn { ohneLenker := false, ausAnderemEuStaat := true } = .zulassungsbesitzer ∧
    anfrageAn { ohneLenker := true, ausnahmeAbs4 := true, ausAnderemEuStaat := true }
      = .zulassungsbesitzer := by
  decide

/-- Was der Zulassungsbesitzer der Behörde antwortet. -/
inductive Antwort where
  /-- Er nennt den Lenker mit Namen und Anschrift. -/
  | nenntLenker
  /-- Er nennt den Mieter und sagt, dass ohne Beistellung eines Lenkers vermietet wurde. -/
  | nenntMieterOhneBeistellung
  /-- Er gibt nur an, an wen er das Fahrzeug zu dem Zeitpunkt vermietet hat, und sagt nichts zum Lenker (nach
      VwGH 90/03/0164 X03 ist daraus zu schließen, dass ohne Lenker vermietet wurde). -/
  | nenntNurMieter
  /-- Er nennt den Mieter und sagt ausdrücklich, dass er offenlässt, ob mit oder ohne Lenker vermietet wurde. -/
  | nenntMieterLaesstOffen
  deriving DecidableEq, Repr

/-- § 103 Abs 2 Satz 2 und § 103a Abs 2 KFG nach VwGH 90/03/0164: Genügt die Antwort? Die Angabe des
    Lenkers genügt, wenn sie richtig ist; die Angabe des Mieters (auch die bloße Angabe, an wen vermietet
    wurde, VwGH 90/03/0164 X03) nur, wenn ohne Beistellung eines Lenkers vermietet wurde (Mieterfall) und die
    Angabe richtig ist. Wer ausdrücklich offenlässt, genügt nie. -/
def genuegt (v : Vermietung) (richtig : Bool) : Antwort → Bool
  | .nenntLenker => richtig
  | .nenntMieterOhneBeistellung => richtig && v.mieterfall
  | .nenntNurMieter => richtig && v.mieterfall
  | .nenntMieterLaesstOffen => false

/-- Befund (VwGH 90/03/0164 X03): Die bloße Nennung des Mieters genügt wie die ausdrückliche Angabe „ohne
    Lenker“; aus ihr ist zu schließen, dass ohne Lenker vermietet wurde. -/
theorem nur_mieter_genuegt (v : Vermietung) (r : Bool) :
    genuegt v r .nenntNurMieter = genuegt v r .nenntMieterOhneBeistellung := rfl

/-- Befund: Ausdrückliches Offenlassen genügt nie, wie auch die Vermietung beschaffen ist. -/
theorem offenlassen_genuegt_nie (v : Vermietung) (r : Bool) :
    genuegt v r .nenntMieterLaesstOffen = false := rfl

/-- Was als Nächstes gilt. -/
inductive Folge where
  /-- Die Auskunft ist erteilt, die Sache erledigt (Lenker genannt). -/
  | erledigt
  /-- Der Mieter ist nun auskunftspflichtig (Z 3, § 103 Abs 2 Satz 2 sinngemäß). -/
  | mieterAuskunftspflichtig
  /-- Die Auskunft genügt nicht: Der Zulassungsbesitzer hat seine Pflicht (objektiv) verletzt. -/
  | pflichtVerletzt
  deriving DecidableEq, Repr

/-- Folge der Antwort des Zulassungsbesitzers. -/
def folge (v : Vermietung) (richtig : Bool) (a : Antwort) : Folge :=
  if genuegt v richtig a then
    match a with
    | .nenntLenker => .erledigt
    | _ => .mieterAuskunftspflichtig
  else .pflichtVerletzt

/-- Beispiele für die Auskunft: Der Autovermieter nennt den Mieter klar (genügt, der Mieter ist nun
    auskunftspflichtig); er lässt offen (verletzt); er nennt den Mieter, obwohl mit Lenker vermietet wurde
    (verletzt); er nennt den richtigen Lenker (erledigt); er nennt falsch (verletzt). -/
theorem auskunft_beispiele :
    genuegt { ohneLenker := true } true .nenntMieterOhneBeistellung = true ∧
    genuegt { ohneLenker := true } true .nenntMieterLaesstOffen = false ∧
    genuegt { ohneLenker := false } true .nenntMieterOhneBeistellung = false ∧
    genuegt { ohneLenker := false } true .nenntLenker = true ∧
    genuegt { ohneLenker := true } false .nenntLenker = false := by
  decide

/-- Beispiele: alle drei Folgen. -/
theorem folge_beispiele :
    folge { ohneLenker := true } true .nenntMieterOhneBeistellung = .mieterAuskunftspflichtig ∧
    folge { ohneLenker := true } true .nenntLenker = .erledigt ∧
    folge { ohneLenker := true } true .nenntMieterLaesstOffen = .pflichtVerletzt ∧
    folge { ohneLenker := true } true .nenntNurMieter = .mieterAuskunftspflichtig := by
  decide

/-- Befund: Anschluss an `KFG/Lenkerauskunft`: Der Mieter ist an die Stelle des Zulassungsbesitzers
    getreten; wer die Auskunft nicht erteilen kann, benennt die Person, die es kann (wie dort
    `auskunftspflichtiger`). -/
theorem mieter_wie_zulassungsbesitzer :
    traeger .par103Abs2 true false = .mieter ∧
    Lenkerauskunft.auskunftspflichtiger .gewoehnlich true = .zulassungsbesitzer ∧
    Lenkerauskunft.auskunftspflichtiger .gewoehnlich false = .benanntePerson := by
  decide

end AustrianLawLean.KFG.Mietfahrzeug
