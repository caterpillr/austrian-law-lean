import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Ersterwerb, Sanierung, Baubeginn und Endabrechnung (§§ 22 bis 25, 47, 49, 50)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 28. Dezember 2026:
§ 22 (`LST40014124`), § 23 (`LST40014125`), § 24 (`LST40029934`), § 25 (`LST40014127`), § 47 (`LST40020312`), § 49 (`LST40014151`),
§ 50 (`LST40014152`).

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 22 Z 3** (`LST40014124`): „die Grundkosten sowie die außerhalb des Baugrundstückes anfallenden Aufschließungskosten zusammen nicht mehr
  als 10 %, in begründeten Ausnahmefällen nicht mehr als 25 % sowie bei Grundstücken im Gebiet der Stadtgemeinde Graz nicht mehr als 30% der
  Gesamtbaukosten“
* **§ 23 Abs 1 Z 1** (`LST40014125`): „die Baubewilligung für die Errichtung des Gebäudes muss mindestens 30 Jahre vor Einbringung des Ansuchens
  um Förderung der Sanierung erteilt worden sein“
* **§ 24 Abs 2** (`LST40029934`): „Als umfassende Sanierung gilt eine in beträchtlichem Umfang über die notwendige Erhaltung hinausgehende
  Sanierung von Gebäuden und Gebäudeteilen mit mindestens drei Wohnungen sowie von Wohnheimen“
* **§ 24 Abs 3:** „Erhaltungsarbeiten dürfen gefördert werden, wenn es sich um eine umfassende Sanierung (Abs. 2) oder um Maßnahmen im Sinne
  des § 3 Abs. 2 Mietrechtsgesetz handelt.“
* **§ 49 Abs 1** (`LST40014151`): „Mit einer Bauführung gemäß dem II. bis IV. Hauptstück darf vor schriftlicher Zusicherung der Förderung bzw.
  schriftlicher Zustimmung gemäß § 22 oder schriftlicher Zustimmung zum vorzeitigen Baubeginn nicht begonnen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Nach § 56: §§ 22, 23 und 50 ab dem 10. September 2009 (Abs 23 nennt §§ 21, 22, § 23 Abs 1 Z 1 und 2 und § 50 Abs 3; für § 23 Abs 2 und
§ 50 Abs 1 und 2 ist der Tag eine vorsichtige Untergrenze), § 24 Abs 1 und 2 ab dem 26. Oktober 2022 (Abs 38), § 24 Abs 3 ab dem
10. Dezember 2019 (Abs 36), § 47 Abs 3 ab dem 8. Oktober 2004 (Abs 18), § 49 ab dem 17. Oktober 1998 (Abs 7). §§ 24 Abs 4 und 25 tragen
keinen eigenen Zeitpunkt; das Modell antwortet ab dem 1. Jänner 1993 (**Lesart**). Vorher `none`.

## Rechtsprechung

* VwGH Ro 2018/16/0015, 2. 6. 2021 (ECLI:AT:VWGH:2021:RO2018160015.J04, zu § 47 Abs 1): »Bei dem hier vorliegenden Schreiben "Vorinformation zur
  Förderung" handelt es sich um bloße Wissenserklärungen, die noch keinen Rechtsanspruch auf eine Förderung gewähren« (vgl. den Rechtssatz im
  RIS). Als **Anwendung** folgt: Ein solches Schreiben ist nicht die „schriftliche Zusicherung“, die § 49 Abs 1 verlangt; die Eingabe
  `schriftlicheZusicherungOderZustimmung` ist dafür `false`.

Abgefragt (28. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §N"` bei `Justiz` und `Vwgh` für §§ 22, 23, 24, 25, 47, 49 und 50; außer dem
genannten Rechtssatz zu § 47 keine Treffer.

## Befunde

* **Grazer Grundstücke** (`graz_ohne_ausnahmefall_offen`): § 22 Z 3 nennt für Graz 30 Prozent, ohne zu sagen, ob das auch ohne begründeten
  Ausnahmefall gilt. Ohne festgestellten Ausnahmefall antwortet das Modell dort zwischen 10 und 30 Prozent mit `offen`.
* **§ 22 Z 3 nennt keinen Höchstbetrag, obwohl der nächste Satz von einem spricht.** Der Text erlaubt, den „in Z 3 angeführten Betrag“ bei
  ökologischen Maßnahmen zu übersteigen, und nennt danach den „Betrag in der Höhe von 2550 Euro pro Quadratmeter Nutzfläche“; Z 3 selbst
  enthält nur Prozentsätze. Das Modell prüft deshalb keinen Höchstbetrag.
* **Am Tag vor Ablauf von 30 Jahren ist das Gebäude zu jung** (`dreissig_jahre_grenze_stmk_wfg`).

## Nicht modelliert

* § 22 Z 1 und 4 (Raumordnung, Sicherstellung der Fertigstellung) sind Eingaben in `ersterwerbZustimmung`; der Verweis in Z 3 auf § 5 Abs 1
  Z 1 bis 8 ist die Eingabe `paragraph5Erfuellt`. Der Höchstbetrag von 2550 Euro.
* § 21 (Voraussetzungen der Förderung des Ersterwerbs: als erste Eigentumswohnung, Benützungsbewilligung grundsätzlich höchstens drei Jahre
  alt, begünstigt) ist nicht modelliert.
* § 10a Abs 2 stellt der Errichtung eines Eigenheimes andere Errichtungen einer Wohnung zur eigenen Versorgung gleich; ob ein Vorhaben
  darunter fällt, entscheidet der Aufrufer (`Bauart.eigenheim`, `Abschlussart.eigenheim`).
* § 12 Abs 3: Pfandrecht für das Förderungsdarlehen samt vorrangigen Pfandrechten höchstens die Gesamtbaukosten, bei Eigenheimen 70 %.
* @nicht-modelliert 20000948/p23/z3: Planung und Ausführung „sollen“ die Bausubstanz schonen; kein Ausschluss.
* @nicht-modelliert 20000948/p24/abs1: Katalog der Sanierungsmaßnahmen („insbesondere“); nur Z 13 (Assanierung) ist gerechnet.
* @nicht-modelliert 20000948/p47/abs4: Bedingungen der Zusicherung über die Aufgabe der bisherigen Wohnung.
* @nicht-modelliert 20000948/p23/t1: Einleitungssatz mit „kann“; die Bedingungen stehen in Z 1 und 2.
* @nicht-modelliert 20000948/p24/abs2/satz2: Einleitung der Ausnahmen.
* @nicht-modelliert 20000948/p24/abs2/strich2: Nebengebäude bei sonstigen Bauvorhaben.
* @nicht-modelliert 20000948/p24/abs2/s1: Ausstattungsstandard, unbefristete Mietverträge, Vorrang begünstigter Personen, Verordnung; die Gleichstellung der Maßnahmen für Schwerbehinderte rechnet `umfassend`.
* @nicht-modelliert 20000948/p49/abs3: entfallen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22–25, 47, 49, 50 Stmk WFG 1993 | `graz_ohne_ausnahmefall_offen`, `dreissig_jahre_grenze_stmk_wfg`, `eigenheim_ohne_zusicherung`

namespace AustrianLawLean.StmkWFG.Sanierung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 56 Abs 23. -/
def fassung2009 : Datum := ⟨2009, 9, 10⟩
/-- § 56 Abs 38. -/
def fassung2022 : Datum := ⟨2022, 10, 26⟩
/-- § 56 Abs 36. -/
def fassung2019 : Datum := ⟨2019, 12, 10⟩
/-- § 56 Abs 18. -/
def fassung2004 : Datum := ⟨2004, 10, 8⟩
/-- § 56 Abs 7. -/
def fassung1998 : Datum := ⟨1998, 10, 17⟩
/-- Wiederverlautbarte Fassung. -/
def fassungWv : Datum := ⟨1993, 1, 1⟩

/-! ## Zustimmung zur Errichtung für den Ersterwerb (§ 22) -/

/-- Die Angaben zu § 22. -/
structure Bauvorhaben where
  /-- Die Zustimmung wird einem befugten Bauträger erteilt. -/
  befugterBautraeger : Bool
  /-- Z 1: entspricht den Grundsätzen der Raumordnung. -/
  raumordnung : Bool
  /-- Z 2: Zahl der Wohnungen. -/
  wohnungen : Nat
  /-- Z 2: enthält freistehende Eigenheime. -/
  freistehendeEigenheime : Bool
  /-- Z 3: § 5 Abs 1 Z 1 bis 8 erfüllt. -/
  paragraph5Erfuellt : Bool
  /-- Z 3: Grund- und auswärtige Aufschließungskosten in Cent. -/
  grundkostenCent : Nat
  /-- Z 3: Gesamtbaukosten in Cent. -/
  gesamtbaukostenCent : Nat
  /-- Z 3: begründeter Ausnahmefall. -/
  ausnahmefall : Wertung
  /-- Z 3: Grundstück im Gebiet der Stadtgemeinde Graz. -/
  graz : Bool
  /-- Z 4: Fertigstellung sichergestellt. -/
  fertigstellungGesichert : Bool

/-- Liegt der Grundkostenanteil höchstens bei `prozent`? -/
def anteilHoechstens (v : Bauvorhaben) (prozent : Nat) : Bool := decide (100 * v.grundkostenCent ≤ prozent * v.gesamtbaukostenCent)

/-- § 22 Z 3: Grundkostenanteil. Bis 10 % erfüllt; in Ausnahmefällen bis 25 %; in Graz bis 30 %, wobei offen ist, ob dafür ein
    Ausnahmefall nötig ist. -/
def grundkostenanteil (v : Bauvorhaben) : Wertung :=
  if anteilHoechstens v 10 then .ja
  else if v.graz then
    (if anteilHoechstens v 30 then Wertung.oder v.ausnahmefall .offen else .nein)
  else if anteilHoechstens v 25 then v.ausnahmefall
  else .nein

/-- § 22: Darf die Zustimmung erteilt werden? Sind alle Voraussetzungen erfüllt, „kann“ sie erteilt werden (`offen`). `none` vor dem
    10. September 2009.
    @key p22 -/
def ersterwerbZustimmung (stichtag : Datum) (v : Bauvorhaben) : Option Wertung :=
  if Datum.lt stichtag fassung2009 then none
  else
    let tatsachen := v.befugterBautraeger && v.raumordnung && decide (3 ≤ v.wohnungen) && !v.freistehendeEigenheime
      && v.paragraph5Erfuellt && v.fertigstellungGesichert
    some (Wertung.und (if tatsachen then .offen else .nein) (grundkostenanteil v))

/-! ## Förderungsvoraussetzungen der Sanierung (§ 23) -/

/-- § 23 Abs 1 Z 1 lit a bis e: Maßnahmen, für die die 30 Jahre nicht gelten. -/
inductive Ausnahmemassnahme where
  | fernwaerme
  | energieOderOekologie
  | neueEnergieanlage
  | sicherheit
  | behinderteOderAlte
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Z 1: Sind seit der Baubewilligung mindestens 30 Jahre vergangen? -/
def dreissigJahre (baubewilligung ansuchen : Datum) : Bool := Datum.le (Datum.plusJahre baubewilligung 30) ansuchen

/-- § 23 Abs 1 Z 1 und 2 letzter Satz: Altersvoraussetzung. `neuerWohnraumImEigenheim` hebt sie auf. `none` vor dem 10. September 2009.
    @key p23/z1 -/
def alterErfuellt (stichtag baubewilligung ansuchen : Datum) (ausnahme : Option Ausnahmemassnahme) (neuerWohnraumImEigenheim : Bool) :
    Option Bool :=
  if Datum.lt stichtag fassung2009 then none
  else some (ausnahme.isSome || neuerWohnraumImEigenheim || dreissigJahre baubewilligung ansuchen)

/-- § 23 Abs 1 Z 2: Wohnungsgröße nach der Sanierung (Nutzfläche in Quadratdezimetern, damit 30 und 150 m² exakt sind) und baulicher
    Abschluss. Gilt bei umfassenden Sanierungen und Maßnahmen nach § 24 Abs 1 Z 7, 8 und 12; sonst `ja`.
    @key p23/z2 -/
def groesseErfuellt (stichtag : Datum) (betroffen neuerWohnraumImEigenheim : Bool) (nutzflaecheDm2 : Nat) (baulichAbgeschlossen : Bool) :
    Option Bool :=
  if Datum.lt stichtag fassung2009 then none
  else some (!betroffen ||
    (decide (3000 ≤ nutzflaecheDm2) && (neuerWohnraumImEigenheim || decide (nutzflaecheDm2 ≤ 15000)) && baulichAbgeschlossen))

/-- § 23 Abs 2: Ausschlüsse. -/
structure Gebaeude where
  /-- Z 1: Eigentum oder Benützung eines fremden Staates oder Bevorrechtigten zu Vertretungs- oder Wohnzwecken Exterritorialer. -/
  exterritorial : Bool
  /-- Z 2: soll nach der Sanierung dem dringenden Wohnbedürfnis der Bewohner regelmäßig dienen. -/
  dientWohnbeduerfnis : Bool
  /-- Z 3: der geförderte Teil dient Wohnzwecken. -/
  wohnzwecke : Bool

/-- § 23 Abs 2: Ist das Gebäude ausgeschlossen? `none` vor dem 10. September 2009.
    @key p23/abs2 -/
def ausgeschlossen (stichtag : Datum) (g : Gebaeude) : Option Bool :=
  if Datum.lt stichtag fassung2009 then none
  else some (g.exterritorial || !g.dientWohnbeduerfnis || !g.wohnzwecke)

/-! ## Sanierungsarten und Förderungswerber (§§ 24, 25) -/

/-- § 24 Abs 2: umfassende Sanierung. `begruendet` und `gemeindeOderGbv` eröffnen die Unterschreitung der drei Wohnungen; Maßnahmen für
    Schwerbehinderte (mindestens 80 % Erwerbsminderung) sind gleichgestellt; `dientSchwerbehinderten` sagt, ob die Maßnahme deren
    Wohnbedürfnissen dient. `ueberErhaltung` ist die Wertung „in beträchtlichem Umfang
    über die notwendige Erhaltung hinaus“. `none` vor dem 26. Oktober 2022.
    @key p24/abs2/satz1
    @key p24/abs2/strich1 -/
def umfassend (stichtag : Datum) (ueberErhaltung : Wertung) (wohnungen : Nat) (wohnheim gemeindeOderGbv : Bool) (begruendet : Wertung)
    (erwerbsminderungProzent : Nat) (dientSchwerbehinderten : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung2022 then none
  else
    let zahl : Wertung := if wohnheim || decide (3 ≤ wohnungen) then .ja else if gemeindeOderGbv then begruendet else .nein
    some (Wertung.oder (Wertung.und (if 80 ≤ erwerbsminderungProzent then .ja else .nein) dientSchwerbehinderten) (Wertung.und ueberErhaltung zahl))

/-- § 24 Abs 1 Z 13: Assanierung: Das Bauwerk ist zumindest nicht als Ganzes erhaltenswert und es entstehen Neubauten oder ein
    Neubauanteil von mindestens 50 %. „Unter der Bedingung“: Sind die Bedingungen erfüllt, ist die Förderung damit nicht zugesagt (`offen`). -/
def assanierungZulaessig (stichtag : Datum) (nichtAlsGanzesErhaltenswert : Wertung) (neubauanteilProzent : Nat) (neubautenGeschaffen : Bool) : Option Wertung :=
  if Datum.lt stichtag fassung2022 then none
  else some (Wertung.und (Wertung.und nichtAlsGanzesErhaltenswert (if neubautenGeschaffen || decide (50 ≤ neubauanteilProzent) then .ja else .nein)) .offen)

/-- § 24 Abs 3: Dürfen Erhaltungsarbeiten gefördert werden? `none` vor dem 10. Dezember 2019.
    @key p24/abs3 -/
def erhaltungFoerderbar (stichtag : Datum) (istUmfassend : Wertung) (massnahmeNachMrg3Abs2 : Bool) : Option Wertung :=
  if Datum.lt stichtag fassung2019 then none
  else some (Wertung.oder istUmfassend (if massnahmeNachMrg3Abs2 then .ja else .nein))

/-- § 24 Abs 4: Zentralheizungen in Häusern mit mehr als zwei Wohnungen „darf nur gefördert werden, wenn“ eine Verbrauchserfassung je
    Benützer vorgesehen ist: ohne sie `nein`, sonst `offen`, weil damit nur diese Bedingung erfüllt ist.
    @key p24/abs4 -/
def heizungFoerderbar (stichtag : Datum) (wohnungen : Nat) (verbrauchserfassung : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungWv then none else some (if decide (wohnungen ≤ 2) || verbrauchserfassung then .offen else .nein)

/-- Wer die Förderung beantragt (§ 25). -/
inductive Antragsteller where
  /-- Eigentümer des Gebäudes, Bauberechtigter oder bestellter Verwalter. -/
  | eigentuemerOderVerwalter
  /-- Wohnungseigentümer oder Miteigentümer, der eine in seinem Haus gelegene Wohnung selbst benützt. -/
  | bewohner
  /-- Mieter; `vermieterZustimmung`: Zustimmung des Vermieters zu den Arbeiten nachgewiesen (§ 45 Abs 3, bei Förderung nach § 28). -/
  | mieter (vermieterZustimmung : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 25: Darf diesem Werber eine Förderung gewährt werden? Die Bewohner nur bei Maßnahmen innerhalb einer Wohnung; Mieter, die um
    Zuschüsse nach § 28 ansuchen, brauchen nach § 45 Abs 3 die Zustimmung des Vermieters. § 25 sagt „darf nur … gewährt werden“: Wer nicht
    in Betracht kommt, `nein`; sonst `offen`, weil eine Förderung damit nicht zugesagt ist.
    @key p25 -/
def werberZulaessig (stichtag : Datum) (a : Antragsteller) (innerhalbEinerWohnung zuschuesseNachParagraph28 : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungWv then none
  else some (if (match a with
    | .eigentuemerOderVerwalter => true
    | .bewohner => innerhalbEinerWohnung
    | .mieter z => innerhalbEinerWohnung && (!zuschuesseNachParagraph28 || z)
    | .sonstige => false) then .offen else .nein)

/-! ## Zusicherung, Baubeginn, Endabrechnung (§§ 47, 49, 50) -/

/-- § 47 Abs 3: Skonti-, Bankkonto-Pflicht bei Gebäuden mit mehr als zwei Wohnungen, Wohnheimen und umfassenden Sanierungen.
    `none` vor dem 8. Oktober 2004.
    @key p47/abs3 -/
def bankkontoPflicht (stichtag : Datum) (errichtetWohnungen : Nat) (wohnheim umfassendeSanierung : Bool) : Option Bool :=
  if Datum.lt stichtag fassung2004 then none
  else some (decide (2 < errichtetWohnungen) || wohnheim || umfassendeSanierung)

/-- Art des Vorhabens für § 49. -/
inductive Bauart where
  /-- Errichtung eines Eigenheimes; gleichgestellt ist nach § 10a Abs 2 eine andere Errichtung einer Wohnung zur eigenen Versorgung. -/
  | eigenheim
  /-- Sanierung, die nicht umfassend ist. -/
  | sonstigeSanierung
  /-- Alle anderen Vorhaben nach dem II. bis IV. Hauptstück. -/
  | andere
  deriving DecidableEq, Repr

/-- § 49 Abs 1: Darf vor der Zusicherung oder Zustimmung begonnen worden sein? Für Eigenheime gilt statt des Verbots: Die ohne wesentliche
    Unterbrechung geführte Bauführung darf beim Ansuchen nicht abgeschlossen sein. Zu einer wesentlich unterbrochenen Bauführung sagt der
    Text nichts (`offen`, **Lesart**, auch wenn der Bau noch nicht abgeschlossen ist). `none` vor dem 17. Oktober 1998.
    @key p49/abs1 -/
def baubeginnUnschaedlich (stichtag : Datum) (art : Bauart) (schriftlicheZusicherungOderZustimmung bauAbgeschlossenBeiAnsuchen : Bool)
    (ohneWesentlicheUnterbrechung : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung1998 then none
  else some (if schriftlicheZusicherungOderZustimmung then .ja else match art with
    | .eigenheim => match ohneWesentlicheUnterbrechung with
      | .ja => if bauAbgeschlossenBeiAnsuchen then .nein else .ja
      | _ => .offen
    | .sonstigeSanierung => .ja
    | .andere => .nein)

/-- § 49 Abs 2: Zustimmung zum vorzeitigen Baubeginn: nur möglich, wenn alle Voraussetzungen der Erledigung gegeben sind; einen Anspruch
    auf Förderung gibt sie nicht.
    @key p49/abs2 -/
def vorzeitigerBaubeginnMoeglich (stichtag : Datum) (alleVoraussetzungen : Bool) : Option Wertung :=
  if Datum.lt stichtag fassung1998 then none else some (if alleVoraussetzungen then .offen else .nein)

/-- Was § 50 nach Abschluss verlangt. -/
inductive Nachweis where
  /-- Endabrechnung (Abs 1). -/
  | endabrechnung
  /-- Nachweis der Fertigstellung (Abs 2). -/
  | fertigstellung
  /-- Nachweis des Bezuges (Abs 3). -/
  | bezug
  /-- Bezug und Endabrechnung (Abs 3 Satz 2). -/
  | bezugUndEndabrechnung
  deriving DecidableEq, Repr

/-- Art des Vorhabens für § 50. -/
inductive Abschlussart where
  | eigenheim
  | ersterwerb (uebersteigtHoechstbetragOekologisch : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 50: verlangter Nachweis. `none` vor dem 10. September 2009.
    @key p50 -/
def nachweisNachAbschluss (stichtag : Datum) : Abschlussart → Option Nachweis
  | a => if Datum.lt stichtag fassung2009 then none
    else some (match a with
      | .eigenheim => .fertigstellung
      | .ersterwerb true => .bezugUndEndabrechnung
      | .ersterwerb false => .bezug
      | .sonstige => .endabrechnung)

/-! ## Sätze -/

/-- In Graz ohne Ausnahmefall: an den Werten 11, 25 und 30 Prozent offen (die Grenze bei 31 Prozent zeigt ein Beispiel). -/
theorem graz_ohne_ausnahmefall_offen :
    ∀ g ∈ [11, 25, 30], grundkostenanteil ⟨true, true, 3, false, true, g, 100, .nein, true, true⟩ = .offen := by decide

/-- Am Tag vor dem 30. Jahrestag ist das Gebäude zu jung, am Jahrestag nicht mehr. -/
theorem dreissig_jahre_grenze_stmk_wfg :
    dreissigJahre ⟨1996, 6, 2⟩ ⟨2026, 6, 1⟩ = false ∧ dreissigJahre ⟨1996, 6, 1⟩ ⟨2026, 6, 1⟩ = true := by decide +kernel

/-- Ein nicht fertiges, ohne wesentliche Unterbrechung gebautes Eigenheim darf ohne Zusicherung in Bau sein; bei `andere` Vorhaben (etwa
    Geschoßbau) nicht. -/
theorem eigenheim_ohne_zusicherung (s : Datum) (h : Datum.lt s fassung1998 = false) :
    baubeginnUnschaedlich s .eigenheim false false .ja = some .ja ∧ baubeginnUnschaedlich s .andere false false .ja = some .nein := by
  simp [baubeginnUnschaedlich, h]

/-! ## Beispiele -/

/-- Muster: Vorhaben mit 10 % Grundkosten. -/
def musterVorhaben : Bauvorhaben := ⟨true, true, 3, false, true, 10, 100, .offen, false, true⟩

example : ersterwerbZustimmung ⟨2026, 1, 1⟩ musterVorhaben = some .offen := by decide
example : ersterwerbZustimmung ⟨2026, 1, 1⟩ { musterVorhaben with wohnungen := 2 } = some .nein := by decide
example : ersterwerbZustimmung ⟨2026, 1, 1⟩ { musterVorhaben with freistehendeEigenheime := true } = some .nein := by decide
example : ersterwerbZustimmung ⟨2009, 9, 9⟩ musterVorhaben = none := by decide
example : grundkostenanteil { musterVorhaben with grundkostenCent := 25, ausnahmefall := .ja } = .ja := by decide
example : grundkostenanteil { musterVorhaben with grundkostenCent := 25, ausnahmefall := .nein } = .nein := by decide
example : grundkostenanteil { musterVorhaben with grundkostenCent := 26, ausnahmefall := .ja } = .nein := by decide
example : grundkostenanteil { musterVorhaben with grundkostenCent := 31, ausnahmefall := .ja, graz := true } = .nein := by decide
example : grundkostenanteil { musterVorhaben with grundkostenCent := 30, ausnahmefall := .ja, graz := true } = .ja := by decide
example : alterErfuellt ⟨2026, 6, 1⟩ ⟨1996, 6, 2⟩ ⟨2026, 6, 1⟩ none false = some false := by decide +kernel
example : alterErfuellt ⟨2026, 6, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 6, 1⟩ (some .fernwaerme) false = some true := by decide +kernel
example : alterErfuellt ⟨2026, 6, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 6, 1⟩ none true = some true := by decide +kernel
example : groesseErfuellt ⟨2026, 6, 1⟩ true false 3000 true = some true := by decide
example : groesseErfuellt ⟨2026, 6, 1⟩ true false 2999 true = some false := by decide
example : groesseErfuellt ⟨2026, 6, 1⟩ true false 15001 true = some false := by decide
example : groesseErfuellt ⟨2026, 6, 1⟩ true true 15001 true = some true := by decide
example : groesseErfuellt ⟨2026, 6, 1⟩ true false 5000 false = some false := by decide
example : groesseErfuellt ⟨2026, 6, 1⟩ false false 100 false = some true := by decide
example : ausgeschlossen ⟨2026, 1, 1⟩ ⟨false, true, true⟩ = some false := by decide
example : ausgeschlossen ⟨2026, 1, 1⟩ ⟨true, true, true⟩ = some true := by decide
example : ausgeschlossen ⟨2026, 1, 1⟩ ⟨false, false, true⟩ = some true := by decide
example : ausgeschlossen ⟨2026, 1, 1⟩ ⟨false, true, false⟩ = some true := by decide
example : umfassend ⟨2026, 1, 1⟩ .ja 3 false false .offen 0 .nein = some .ja := by decide
example : umfassend ⟨2026, 1, 1⟩ .ja 2 false false .ja 0 .nein = some .nein := by decide
example : umfassend ⟨2026, 1, 1⟩ .ja 2 false true .offen 0 .nein = some .offen := by decide
example : umfassend ⟨2026, 1, 1⟩ .nein 1 false false .nein 80 .ja = some .ja := by decide
example : umfassend ⟨2026, 1, 1⟩ .nein 1 false false .nein 79 .ja = some .nein := by decide
example : umfassend ⟨2026, 1, 1⟩ .ja 1 true false .nein 0 .nein = some .ja := by decide
example : umfassend ⟨2026, 1, 1⟩ .nein 1 false false .nein 80 .nein = some .nein := by decide
example : assanierungZulaessig ⟨2026, 1, 1⟩ .ja 50 false = some .offen := by decide
example : assanierungZulaessig ⟨2026, 1, 1⟩ .ja 49 false = some .nein := by decide
example : assanierungZulaessig ⟨2026, 1, 1⟩ .ja 40 true = some .offen := by decide
example : erhaltungFoerderbar ⟨2026, 1, 1⟩ .nein true = some .ja := by decide
example : erhaltungFoerderbar ⟨2026, 1, 1⟩ .nein false = some .nein := by decide
example : erhaltungFoerderbar ⟨2026, 1, 1⟩ .offen false = some .offen := by decide
example : heizungFoerderbar ⟨2026, 1, 1⟩ 2 false = some .offen := by decide
example : heizungFoerderbar ⟨2026, 1, 1⟩ 3 false = some .nein := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ .bewohner true true = some .offen := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ .bewohner false true = some .nein := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ (.mieter true) true true = some .offen := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ (.mieter false) true true = some .nein := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ (.mieter false) true false = some .offen := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ .sonstige true true = some .nein := by decide
example : werberZulaessig ⟨2026, 1, 1⟩ .eigentuemerOderVerwalter false true = some .offen := by decide
example : bankkontoPflicht ⟨2026, 1, 1⟩ 2 false false = some false := by decide
example : bankkontoPflicht ⟨2026, 1, 1⟩ 3 false false = some true := by decide
example : bankkontoPflicht ⟨2026, 1, 1⟩ 0 false true = some true := by decide
example : baubeginnUnschaedlich ⟨2026, 1, 1⟩ .eigenheim false true .ja = some .nein := by decide
example : baubeginnUnschaedlich ⟨2026, 1, 1⟩ .eigenheim false false .nein = some .offen := by decide
example : baubeginnUnschaedlich ⟨2026, 1, 1⟩ .sonstigeSanierung false true .nein = some .ja := by decide
example : baubeginnUnschaedlich ⟨2026, 1, 1⟩ .andere true false .offen = some .ja := by decide
example : vorzeitigerBaubeginnMoeglich ⟨2026, 1, 1⟩ false = some .nein := by decide
example : vorzeitigerBaubeginnMoeglich ⟨2026, 1, 1⟩ true = some .offen := by decide
example : nachweisNachAbschluss ⟨2026, 1, 1⟩ .eigenheim = some .fertigstellung := by decide
example : nachweisNachAbschluss ⟨2026, 1, 1⟩ (.ersterwerb true) = some .bezugUndEndabrechnung := by decide
example : nachweisNachAbschluss ⟨2026, 1, 1⟩ (.ersterwerb false) = some .bezug := by decide
example : nachweisNachAbschluss ⟨2026, 1, 1⟩ .sonstige = some .endabrechnung := by decide

end AustrianLawLean.StmkWFG.Sanierung
