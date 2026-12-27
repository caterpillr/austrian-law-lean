import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StGB.Amtsverlust
import AustrianLawLean.WrFischG.Aufsicht

/-!
# Wiener Fischereigesetz: Bestätigung und Befugnisse der Fischereiaufseher, Beteiligung von Umweltorganisationen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026, § 57a (`LWI40015041`), § 58 (`LWI40008694`), § 61
(`LWI40017403`); Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen im Gebiete der Stadt Wien (Wiener
Fischereigesetz)‘, LGBl Nr 1/1948.

Zum Vergleich der Festnahme: § 35 VStG (`NOR40206148`).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 58 Abs 2 lit c:** „wenn sie auf frischer Tat oder unmittelbar nach deren Begehung auf Grund glaubwürdiger Hinweise auf
  die Täterschaft betreten werden und sie dem anhaltenden Fischereiaufseher unbekannt sind, sich nicht ausweisen oder ihre
  Identität auch sonst nicht sofort feststellbar ist“.
* **§ 57a Abs 7:** „Die Bestätigung erlischt mit der rechtskräftigen Verurteilung wegen einer mit Strafe bedrohten Handlung,
  mit der gemäß § 27 Abs. 1 StGB bei einem Beamten der Verlust des Amtes verbunden ist.“
* **§ 61 Abs 9:** „Ab dem Tag der Kundmachung auf der elektronischen Plattform gilt der Bescheid diesen
  Umweltorganisationen als zugestellt.“

## Geltungsbeginn

§ 58 steht im RIS seit 1. Jänner 2014 unverändert; § 57a gilt in dieser Fassung seit 14. Dezember 2021; § 61 gilt in dieser
Fassung seit 13. Februar 2025. Die Vorfassung (`LWI40014708`) gab Umweltorganisationen nur eine Beschwerde gegen Ausnahmen nach
§ 47 Abs 1. Für Tage davor antworten die Funktionen mit `none`. § 27 Abs 1 StGB rechnet `StGB.Amtsverlust` in seiner geltenden Fassung.

**Annahme:** Das Gesetz ist anwendbar (§ 1 Abs 5 nimmt etwa anerkannte Teichwirtschaften und Fischzuchtanstalten aus).

## Lesarten

* **Bedingte Nachsicht (§ 57a Abs 7):** Ist der Amtsverlust nach § 44 Abs 2 StGB bedingt nachgesehen oder ist das offen, so
  lässt der Text offen, ob die Bestätigung erlischt.

* **Identität bei der Festnahme (§ 58 Abs 2 lit c):** Die Aufzählung endet mit „oder“, also genügt nach dem Satzbau einer der
  drei Umstände; § 35 Z 1 VStG verlangt für die Organe des öffentlichen Sicherheitsdienstes dagegen alle drei („und“). Wo die
  beiden Lesarten verschieden ausgehen, ist das Ergebnis offen.
* **Nur Eingriff in fremdes Fischereirecht:** lit c nennt die Verwaltungsübertretung nach diesem Gesetz nicht; lit b nennt
  beide.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Justiz; Volltext „Wiener Fischereigesetz“): VwGH kein Treffer, VfGH zwei,
Justiz drei, LVwG fünf. Die drei Entscheidungen des OGH (1 Ob 68/74, 1 Ob 26/91, 5 Ob 193/01w) betreffen Fischereigesetze anderer
Länder. Von den LVwG führt nur LVwG-AV-555/001-2015 das Wiener Fischereigesetz unter seinen Normen (§§ 9, 10, 61 Abs 1); keine
Entscheidung zu diesen Bestimmungen.

## Befunde

* **Wegen einer bloßen Verwaltungsübertretung darf der Aufseher anhalten, aber nicht festnehmen (`keine_festnahme_wegen_vwue`).**
* **Ein dem Aufseher bekannter Täter ohne Ausweis (`nur_ein_umstand_offen`):** Weist er sich nicht aus, so hängt die
  Festnahme an der Lesart.

## Nicht modelliert

* @nicht-modelliert 20000446/p57a/abs2: Inhalt des Antrags.
* @nicht-modelliert 20000446/p57a/abs3: Angelobung und Gelöbnis.
* @nicht-modelliert 20000446/p57a/abs4: Dienstausweis nach Muster.
* @nicht-modelliert 20000446/p57a/abs5: Dienstabzeichen nach Muster.
* @nicht-modelliert 20000446/p57a/abs6: Vormerkungen und Meldepflicht.
* @nicht-modelliert 20000446/p61/abs1: Zuständigkeit des Magistrats.
* @nicht-modelliert 20000446/p61/abs2: Aufsichtsbehörde und Verordnungsermächtigung.
* @nicht-modelliert 20000446/p61/abs3: Anhörung und Beiziehung des Fischereiausschusses im Verfahren.
* @nicht-modelliert 20000446/p61/abs4: Zuständigkeit des Verwaltungsgerichts Wien.
* @nicht-modelliert 20000446/p58/abs1: Tragen des Abzeichens, Vorweisen, Beamtenschutz.
* @nicht-modelliert 20000446/p58/abs3: Übergabe und Rückstellung beschlagnahmter Sachen.
* @nicht-modelliert 20000446/p58/abs2/litg: Abstellen wahrgenommener Tierquälereien; ohne Voraussetzung außer der
  Wahrnehmung, und was eine Tierquälerei ist, sagt dieses Gesetz nicht.
* @nicht-modelliert 20000446/p61/abs6/satz1: Pflicht der Behörde zur Kundmachung; der Tag der Kundmachung ist Eingabe.
* @nicht-modelliert 20000446/p61/abs6/satz2: Akteneinsicht ab dem Tag der Kundmachung; der Tag ist Eingabe, weitere
  Voraussetzungen als die des Abs 5 (`beteiligt`) nennt der Satz nicht.
* @nicht-modelliert 20000446/p61/abs6/satz4: Berücksichtigung der Stellungnahmen „in angemessener Weise“, ohne Maßstab.
* @nicht-modelliert 20000446/p61/abs9/satz1: Pflicht der Behörde zur Kundmachung von Bescheiden für vier Wochen.
* @nicht-modelliert 20000446/p61/abs7: Beschwerde gegen Bescheide bis zu einem Jahr vor dem Inkrafttreten (Übergang).
* @nicht-modelliert 20000446/p61/abs10: Beschwerde gegen Bescheide vom 20. Dezember 2017 bis 30. April 2020 (Übergang).
* § 57b (Ausschussmitglieder als Aufseher), §§ 63, 67 und 68. §§ 62 und 66 stehen in `WrFischG.Uebergang`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57a, 58, 61 Wiener Fischereigesetz: Bestätigung, Anhalten, Festnahme, Beschlagnahme, Beteiligung | `keine_festnahme_wegen_vwue`, `nur_ein_umstand_offen`

namespace AustrianLawLean.WrFischG.Befugnisse

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StGB.Amtsverlust (Verurteilung amtsverlust)
open AustrianLawLean.WrFischG.Aufsicht (Bewerber bestellbar)

def stand58 : Datum := ⟨2014, 1, 1⟩
def stand57a : Datum := ⟨2021, 12, 14⟩
def stand61 : Datum := ⟨2025, 2, 13⟩

/-! ## Bestätigung (§ 57a) -/

/-- § 57a Abs 1: Ist die Bestätigung zu erteilen? Sie darf nur versagt werden, wenn eine Voraussetzung des § 57 Abs 4 fehlt;
    ohne Antrag des Ausübungsberechtigten gibt es keine. Die Bestellung durch den Magistrat nach § 57 Abs 3 (ohne Antrag)
    erfasst die Funktion nicht.
    @key p57a/abs1 -/
def bestaetigung (tag : Datum) (antragAusuebungsberechtigter : Bool) (b : Bewerber) : Option Wertung :=
  if Datum.lt tag stand57a then none else
    (bestellbar tag b).map (und (ofBool antragAusuebungsberechtigter))

/-- § 57a Abs 7: Erlischt die Bestätigung mit dieser rechtskräftigen Verurteilung? Es zählt, ob sie bei einem Beamten den
    Amtsverlust nach § 27 Abs 1 StGB zur Folge hätte; ob der Aufseher Beamter ist, ist unerheblich. `bedingtNachgesehen`
    (§ 44 Abs 2 StGB): Außer bei einem klaren Nein bleibt ein sonst eintretender Amtsverlust offen (Lesart).
    @key p57a/abs7 -/
def erlischt (tag : Datum) (rechtskraeftig : Bool) (v : Verurteilung) (bedingtNachgesehen : Wertung) : Option Wertung :=
  if Datum.lt tag stand57a then none else
    let a := amtsverlust { v with beamter := .ja }
    some (und (ofBool rechtskraeftig) (match bedingtNachgesehen with | .nein => a | _ => und a offen))

/-- § 57a Abs 8: Zu widerrufen ist die Bestätigung, wenn nachträglich ein Umstand eintritt, der sie bei der Vornahme
    ausgeschlossen hätte. `none` vor dem 14. Dezember 2021.
    @key p57a/abs8 -/
def widerrufBestaetigung (tag : Datum) (nachtraeglicherUmstand haetteAusgeschlossen : Wertung) : Option Wertung :=
  if Datum.lt tag stand57a then none else some (und nachtraeglicherUmstand haetteAusgeschlossen)

/-- § 57a Abs 9: Sind Dienstausweis und Dienstabzeichen dem Magistrat zurückzustellen? Nach Erlöschen der Funktion ja; wird
    nur für einen von mehreren Aufsichtsbereichen abberufen, ist bloß der Ausweis zu ändern.
    @key p57a/abs9 -/
def ausweisZurueckstellen (tag : Datum) (funktionErloschen nurEinBereichVonMehreren : Bool) : Option Bool :=
  if Datum.lt tag stand57a then none else some (funktionErloschen && !nurEinBereichVonMehreren)

example : ausweisZurueckstellen ⟨2026, 5, 1⟩ true false = some true ∧
    ausweisZurueckstellen ⟨2026, 5, 1⟩ true true = some false ∧
    ausweisZurueckstellen ⟨2026, 5, 1⟩ false false = some false ∧
    ausweisZurueckstellen ⟨2013, 5, 1⟩ true false = none := by decide

/-- § 57a Abs 10: Der Ausübungsberechtigte muss die Bestellung widerrufen, wenn der Aufseher seinen Aufgaben wiederholt nicht
    nachkommt; er kann sie auch sonst widerrufen (kein Grund nötig).
    @key p57a/abs10 -/
def widerrufPflicht (tag : Datum) (wiederholtNichtNachgekommen : Wertung) : Option Wertung :=
  if Datum.lt tag stand57a then none else some wiederholtNichtNachgekommen

/-! ## Befugnisse (§ 58 Abs 2) -/

/-- Wie der Aufseher die Person antrifft. -/
structure Antreffen where
  /-- Im Aufsichtsgebiet (Fischwasser samt Ufergrundstücken). -/
  imAufsichtsgebiet : Bool
  /-- Auf frischer Tat betreten. -/
  frischeTat : Bool
  /-- Unmittelbar nach der Tat auf Grund glaubwürdiger Hinweise auf die Täterschaft. -/
  unmittelbarDanachMitHinweis : Bool
  /-- Sonst in dringendem Verdacht. -/
  dringenderVerdacht : Bool
  /-- Es geht um einen Eingriff in ein fremdes Fischereirecht. -/
  eingriff : Bool
  /-- Es geht um eine nach diesem Gesetz oder einer Verordnung dazu strafbare Handlung. -/
  strafbar : Bool
  /-- Dem Aufseher unbekannt. -/
  unbekannt : Bool
  /-- Weist sich nicht aus. -/
  weistNichtAus : Bool
  /-- Identität auch sonst nicht sofort feststellbar. -/
  nichtFeststellbar : Bool
  deriving DecidableEq, Repr

/-- § 58 Abs 2 lit b: Anhalten, Identität prüfen, befragen, durchsuchen. Auf frischer Tat oder bei dringendem Verdacht; wer
    nur ‚unmittelbar danach auf Grund glaubwürdiger Hinweise‘ angetroffen wird, dessen dringender Verdacht ist offen.
    @key p58/abs2/satz1
    @key p58/abs2/litb -/
def anhaltenErlaubt (tag : Datum) (a : Antreffen) : Option Wertung :=
  if Datum.lt tag stand58 then none else
    some <|
      if !(a.imAufsichtsgebiet && (a.eingriff || a.strafbar)) then nein
      else if a.frischeTat || a.dringenderVerdacht then ja
      else if a.unmittelbarDanachMitHinweis then offen else nein

/-- § 58 Abs 2 lit c: Festnahme zur Vorführung. Bei Zusammentreffen aller drei Identitätsumstände ja, bei keinem nein,
    dazwischen offen (Lesart).
    @key p58/abs2/litc -/
def festnahmeErlaubt (tag : Datum) (a : Antreffen) : Option Wertung :=
  if Datum.lt tag stand58 then none else
    some <|
      if !(a.imAufsichtsgebiet && a.eingriff && (a.frischeTat || a.unmittelbarDanachMitHinweis)) then nein
      else if a.unbekannt && a.weistNichtAus && a.nichtFeststellbar then ja
      else if a.unbekannt || a.weistNichtAus || a.nichtFeststellbar then offen
      else nein

/-- § 58 Abs 2 lit d: Verfolgung über das Aufsichtsgebiet hinaus und Festnahme dort, aber nur im Land Wien, wenn die Person
    durch Flucht entkommen will und die Festnahme nach lit c zulässig ist.
    @key p58/abs2/litd -/
def verfolgungErlaubt (tag : Datum) (a : Antreffen) (flieht inWien : Bool) : Option Wertung :=
  (festnahmeErlaubt tag a).map (und (ofBool (flieht && inWien)))

/-- Was beschlagnahmt werden darf. -/
inductive Beschlagnahme where
  /-- § 58 Abs 2 lit e: die aus der Tat herrührenden und dazu bestimmten Sachen. -/
  | frischeTat
  /-- § 58 Abs 2 lit f: Sachen, die dem Anschein nach herrühren oder bestimmt sind, ohne glaubwürdigen Rechtfertigungsgrund. -/
  | verdacht
  /-- Weder noch. -/
  | keine
  deriving DecidableEq, Repr

/-- § 58 Abs 2 lit e und f: Beschlagnahme. `frischeTat` und `verdaechtig` beziehen sich auf eine Handlung, die nach diesem
    Gesetz oder einer darauf gegründeten Verordnung strafbar ist. `rechtfertigung`: ein glaubwürdiger Grund für die Mitnahme wird dargetan.
    @key p58/abs2/lite
    @key p58/abs2/litf -/
def beschlagnahme (tag : Datum) (imAufsichtsgebiet frischeTat verdaechtig anschein rechtfertigung : Bool) :
    Option Beschlagnahme :=
  if Datum.lt tag stand58 then none
  else if imAufsichtsgebiet && frischeTat then some .frischeTat
  else if imAufsichtsgebiet && verdaechtig && anschein && !rechtfertigung then some .verdacht
  else some .keine

/-- § 58 Abs 2 lit a: Untersuchen von Wasserfahrzeugen und Anlagen, die für die Fischerei verwendet werden, von Geräten und
    Behältern im Aufsichtsgebiet.
    @key p58/abs2/lita -/
def untersuchungErlaubt (tag : Datum) (imAufsichtsgebiet fuerFischerei : Bool) : Option Bool :=
  if Datum.lt tag stand58 then none else some (imAufsichtsgebiet && fuerFischerei)

/-- § 58 Abs 2 lit a: Betreten eingefriedeter Grundstücke (§ 39 Abs 3) im Aufsichtsgebiet.
    @key p58/abs2/lita -/
def betretenErlaubt (tag : Datum) (imAufsichtsgebiet : Bool) : Option Bool :=
  if Datum.lt tag stand58 then none else some imAufsichtsgebiet

/-! ## Umweltorganisationen (§ 61 Abs 5, 6, 8 und 9) -/

/-- Die Verfahren des § 61 Abs 5. -/
inductive Verfahren where
  /-- Ausnahme nach § 47 Abs 1. -/
  | ausnahme47
  /-- Ausnahme nach § 49a Abs 1. -/
  | ausnahme49a
  /-- Aussetzen nicht heimischer Arten nach § 53 Abs 3. -/
  | aussetzen53
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 61 Abs 5: Darf sich die Umweltorganisation beteiligen? Anerkannt und für Wien zugelassen, ein Verfahren des Abs 5 und eine
    nach der FFH-Richtlinie geschützte Art.
    @key p61/abs5 -/
def beteiligt (tag : Datum) (anerkanntFuerWien geschuetzteArt : Bool) (v : Verfahren) : Option Bool :=
  if Datum.lt tag stand61 then none else
    some (anerkanntFuerWien && geschuetzteArt && (match v with | .anderes => false | _ => true))

/-- § 61 Abs 8 Satz 1: Darf die Umweltorganisation gegen einen Bescheid aus einem dieser Verfahren Beschwerde beim
    Verwaltungsgericht Wien erheben? Die Voraussetzungen sind dieselben wie für die Beteiligung nach Abs 5 (`beteiligt`).
    @key p61/abs8/satz1 -/
def beschwerderecht (tag : Datum) (anerkanntFuerWien geschuetzteArt : Bool) (v : Verfahren) : Option Bool :=
  beteiligt tag anerkanntFuerWien geschuetzteArt v

/-- § 61 Abs 6: Ist die schriftliche Teilnahmeerklärung am `tag` rechtzeitig? Binnen zwei Wochen ab der Kundmachung, Ende
    an einem freien Tag verschoben (§ 33 Abs 2 AVG). `none` auch, wenn der Tag vor der Kundmachung liegt.
    @key p61/abs6/satz3 -/
def teilnahmeRechtzeitig (kundmachung tag : Datum) : Option Bool :=
  if Datum.lt kundmachung stand61 || tag.jahr < 2000 || Datum.lt tag kundmachung then none
  else some (decide (tag.toTag ≤ (fristendeAvg33 (kundmachung.plusTage 14)).toTag))

/-- § 61 Abs 8 Satz 2: Hat die Organisation eine Teilnahmeerklärung abgegeben, so sind erstmals in der Beschwerde vorgebrachte
    Einwendungen nicht zulässig, wenn das erstmalige Vorbringen missbräuchlich oder unredlich ist. Sonst sagt der Satz über die
    Zulässigkeit nichts (`offen`, kein Gegenschluss). Ohne Erklärung sagt er nichts (`none`).
    @key p61/abs8/satz2 -/
def neueEinwendungZulaessig (tag : Datum) (teilnahmeErklaert : Bool) (missbraeuchlich unredlich : Wertung) :
    Option Wertung :=
  if !Datum.lt tag stand61 && teilnahmeErklaert then
    some (match oder missbraeuchlich unredlich with | .ja => nein | _ => offen)
  else none

/-- § 61 Abs 9 Satz 2: Der Tag, ab dem der Bescheid als zugestellt gilt, ist der Tag der Kundmachung auf der Plattform.
    @key p61/abs9/satz2 -/
def zugestelltAm (kundmachung : Datum) : Option Datum :=
  if Datum.lt kundmachung stand61 then none else some kundmachung

/-! ## Sätze und Beispiele -/

/-- **Satz (§ 58 Abs 2 lit c):** Ohne Eingriff in ein fremdes Fischereirecht keine Festnahme, auch auf frischer Tat. -/
theorem keine_festnahme_wegen_vwue (tag : Datum) (h : Datum.lt tag stand58 = false) (a : Antreffen) (ha : a.eingriff = false) :
    festnahmeErlaubt tag a = some nein := by
  simp [festnahmeErlaubt, h, ha]

/-- **Satz (§ 58 Abs 2 lit c, Lesart):** Trifft nur das Sich-nicht-Ausweisen zu, ist die Festnahme offen. -/
theorem nur_ein_umstand_offen (tag : Datum) (h : Datum.lt tag stand58 = false) (a : Antreffen)
    (hg : a.imAufsichtsgebiet = true) (he : a.eingriff = true) (hf : a.frischeTat = true)
    (hu : a.unbekannt = false) (hw : a.weistNichtAus = true) : festnahmeErlaubt tag a = some offen := by
  simp [festnahmeErlaubt, h, hg, he, hf, hu, hw]

/-- **Satz (§ 61 Abs 8 Satz 2):** Die Funktion bejaht die Zulässigkeit nie. -/
theorem wrfischg_einwendung_nie_ja (tag : Datum) (t : Bool) (m u : Wertung) :
    neueEinwendungZulaessig tag t m u ≠ some ja := by
  unfold neueEinwendungZulaessig
  split
  · cases m <;> cases u <;> decide
  · simp

/-- Muster: unbekannte Person ohne Ausweis beim Schwarzfischen. -/
def muster : Antreffen := ⟨true, true, false, false, true, false, true, true, true⟩

example : festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with eingriff := false, strafbar := true } = some nein :=
  keine_festnahme_wegen_vwue _ (by decide) _ rfl
example : festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with unbekannt := false } = some offen :=
  nur_ein_umstand_offen _ (by decide) _ rfl rfl rfl rfl rfl

example : festnahmeErlaubt ⟨2026, 5, 1⟩ muster = some ja ∧
    festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with frischeTat := false, dringenderVerdacht := true } = some nein ∧
    festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with frischeTat := false, unmittelbarDanachMitHinweis := true } = some ja ∧
    festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with unbekannt := false, weistNichtAus := false, nichtFeststellbar := false } = some nein ∧
    festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with imAufsichtsgebiet := false } = some nein ∧
    anhaltenErlaubt ⟨2026, 5, 1⟩ { muster with eingriff := false, strafbar := true } = some ja ∧
    anhaltenErlaubt ⟨2026, 5, 1⟩ { muster with frischeTat := false } = some nein ∧
    anhaltenErlaubt ⟨2026, 5, 1⟩ { muster with frischeTat := false, dringenderVerdacht := true } = some ja ∧
    anhaltenErlaubt ⟨2026, 5, 1⟩ { muster with frischeTat := false, unmittelbarDanachMitHinweis := true } = some offen ∧
    betretenErlaubt ⟨2026, 5, 1⟩ true = some true ∧ betretenErlaubt ⟨2026, 5, 1⟩ false = some false ∧
    verfolgungErlaubt ⟨2026, 5, 1⟩ muster true true = some ja ∧ verfolgungErlaubt ⟨2026, 5, 1⟩ muster true false = some nein ∧
    verfolgungErlaubt ⟨2026, 5, 1⟩ muster false true = some nein ∧ festnahmeErlaubt ⟨2013, 5, 1⟩ muster = none := by decide

example : beschlagnahme ⟨2026, 5, 1⟩ true true false false false = some .frischeTat ∧
    beschlagnahme ⟨2026, 5, 1⟩ true false true true false = some .verdacht ∧
    beschlagnahme ⟨2026, 5, 1⟩ true false true true true = some .keine ∧
    beschlagnahme ⟨2026, 5, 1⟩ false true true true false = some .keine ∧
    untersuchungErlaubt ⟨2026, 5, 1⟩ true true = some true ∧ untersuchungErlaubt ⟨2026, 5, 1⟩ false true = some false := by decide

open AustrianLawLean.StGB.Amtsverlust in
example : bestaetigung ⟨2026, 5, 1⟩ true AustrianLawLean.WrFischG.Aufsicht.musterBewerber = some ja ∧
    bestaetigung ⟨2026, 5, 1⟩ false AustrianLawLean.WrFischG.Aufsicht.musterBewerber = some nein ∧
    erlischt ⟨2026, 5, 1⟩ true { AustrianLawLean.StGB.Amtsverlust.muster 13 0 with beamter := .nein } nein = some ja ∧
    erlischt ⟨2026, 5, 1⟩ true (AustrianLawLean.StGB.Amtsverlust.muster 13 0) ja = some offen ∧
    erlischt ⟨2026, 5, 1⟩ true (AustrianLawLean.StGB.Amtsverlust.muster 12 0) nein = some nein ∧
    erlischt ⟨2026, 5, 1⟩ false (AustrianLawLean.StGB.Amtsverlust.muster 13 0) nein = some nein := by decide

example : widerrufBestaetigung ⟨2026, 5, 1⟩ ja ja = some ja ∧ widerrufBestaetigung ⟨2026, 5, 1⟩ ja nein = some nein ∧
    widerrufBestaetigung ⟨2021, 12, 13⟩ ja ja = none ∧ widerrufPflicht ⟨2026, 5, 1⟩ offen = some offen ∧
    widerrufPflicht ⟨2013, 12, 31⟩ ja = none ∧
    beteiligt ⟨2026, 5, 1⟩ true true .ausnahme49a = some true ∧ beteiligt ⟨2026, 5, 1⟩ true true .anderes = some false ∧
    beteiligt ⟨2026, 5, 1⟩ false true .ausnahme47 = some false ∧ beteiligt ⟨2026, 5, 1⟩ true false .aussetzen53 = some false ∧
    beteiligt ⟨2025, 2, 12⟩ true true .ausnahme47 = none ∧ neueEinwendungZulaessig ⟨2026, 5, 1⟩ true nein nein = some offen ∧
    neueEinwendungZulaessig ⟨2026, 5, 1⟩ true ja nein = some nein ∧ neueEinwendungZulaessig ⟨2026, 5, 1⟩ true offen nein = some offen ∧
    neueEinwendungZulaessig ⟨2026, 5, 1⟩ false nein nein = none ∧ beschwerderecht ⟨2026, 5, 1⟩ true true .ausnahme47 = some true ∧ zugestelltAm ⟨2026, 5, 4⟩ = some ⟨2026, 5, 4⟩ := by decide

-- Kundmachung Freitag, 1. Mai 2026: 14 Tage später ist Freitag, 15. Mai. Kundmachung Samstag, 2. Mai: der 16. Mai ist ein Samstag.
example : teilnahmeRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 5, 15⟩ = some true ∧ teilnahmeRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 5, 16⟩ = some false ∧
    teilnahmeRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 18⟩ = some true ∧ teilnahmeRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = none ∧ teilnahmeRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 19⟩ = some false := by
  decide +kernel

-- Stichtage: am ersten Tag der Fassung und am Tag davor.
example : widerrufBestaetigung ⟨2021, 12, 14⟩ ja ja = some ja ∧
    neueEinwendungZulaessig ⟨2025, 2, 13⟩ true ja nein = some nein ∧ neueEinwendungZulaessig ⟨2025, 2, 12⟩ true ja nein = none ∧
    teilnahmeRechtzeitig ⟨2025, 2, 13⟩ ⟨2025, 2, 13⟩ = some true ∧ teilnahmeRechtzeitig ⟨2025, 2, 12⟩ ⟨2025, 2, 13⟩ = none := by
  decide +kernel

end AustrianLawLean.WrFischG.Befugnisse
