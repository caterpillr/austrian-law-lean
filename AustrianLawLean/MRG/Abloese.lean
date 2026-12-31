import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verbotene Ablösen und Vereinbarungen (§ 27 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Wortlaut erneut geprüft am 11. Dezember 2026). MRG § 27
(`NOR40021888`). Gesetzesnummer 10002531.

Zitate:
* **§ 27 Abs 1 Z 1 MRG:** „Ungültig und verboten sind 1. Vereinbarungen, wonach der neue Mieter dafür, daß
  der frühere Mieter den Mietgegenstand aufgibt oder sonst ohne gleichwertige Gegenleistung dem Vermieter,
  dem früheren Mieter oder einem anderen etwas zu leisten hat; unter dieses Verbot fallen aber nicht die
  Verpflichtung zum Ersatz der tatsächlichen Übersiedlungskosten oder zum Rückersatz des Aufwandes, den
  der Vermieter dem bisherigen Mieter nach § 10 zu ersetzen hat;“
* **§ 27 Abs 1 Z 2 bis 5 MRG:** „2. Vereinbarungen, wonach der Mieter für den Verzicht des Vermieters auf
  die Geltendmachung eines Kündigungsgrundes dem Vermieter oder einem anderen etwas zu leisten hat; 3.
  Vereinbarungen, wonach für die Vermittlung einer Miete ein offenbar übermäßiges Entgelt zu leisten ist;
  4. Vereinbarungen, wonach von demjenigen, der Erhaltungs- oder Verbesserungsarbeiten im Hause
  durchführt, dem Vermieter, dem Verwalter, einem Mieter oder einer dritten Person, die von einer dieser
  Personen bestimmt wurde, ein Entgelt für die Erteilung oder Vermittlung des Auftrages zur Vornahme der
  Arbeiten zu leisten ist; 5. Vereinbarungen, wonach der Vermieter oder der frühere Mieter sich oder
  einem anderen gegen die guten Sitten Leistungen versprechen läßt, die mit dem Mietvertrag in keinem
  unmittelbaren Zusammenhang stehen.“
* **§ 27 Abs 2 lit b MRG:** „Unter die Verbote des Abs. 1 fallen nicht […] b) Beträge, die bei Abschluß
  des Mietvertrages vom Mieter für den Verzicht des Vermieters auf den Kündigungsgrund des § 30 Abs. 2 Z
  4 und 6 gezahlt werden, sofern die konkreten Umstände, die für den Mieter schon damals den Abschluß des
  Mietvertrages ohne einen solchen Verzicht sinnlos gemacht hätten, nachgewiesen werden und der für den
  Verzicht gezahlte Betrag den Hauptmietzins für 10 Jahre nicht übersteigt.“
* **§ 27 Abs 3 MRG:** „Was entgegen den Bestimmungen der §§ 15 bis 26 oder den Bestimmungen des Abs. 1
  geleistet wird, kann samt gesetzlichen Zinsen zurückgefordert werden. Auf diesen Rückforderungsanspruch
  kann im voraus nicht rechtswirksam verzichtet werden. Der Anspruch auf Rückforderung der entgegen den
  Bestimmungen der §§ 15 bis 26 vereinnahmten Leistungen verjährt in drei Jahren; der Anspruch auf
  Rückforderung der entgegen den Bestimmungen des Abs. 1 vereinnahmten Leistungen verjährt in zehn
  Jahren.“
* **§ 27 Abs 5 Satz 1 und 2 MRG:** „Wer für sich oder einen anderen Leistungen entgegennimmt oder sich
  versprechen läßt, die mit den Vorschriften des Abs. 1 im Widerspruch stehen, in den Fällen des Abs. 1
  Z 4 auch wer eine solche Leistung erbringt oder verspricht, begeht, sofern die Tat nicht nach anderen
  Bestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis zu 15 000 Euro zu bestrafen. Die Geldstrafe ist unter
  Berücksichtigung der persönlichen Verhältnisse und der wirtschaftlichen Leistungsfähigkeit so zu
  bemessen, daß sie den Wert der nach Abs. 1 unzulässig vereinbarten Leistung, ist aber der Täter bereits
  zweimal wegen einer solchen Verwaltungsübertretung bestraft worden, das Zweifache dieses Wertes
  übersteigt; reicht das gesetzliche Höchstmaß nicht aus, so kann dieses um die Hälfte überschritten
  werden.“

## Rechtsprechung

* **OGH RS0034454** (`ECLI:AT:OGH0002:1992:RS0034454`): Die Verjährung des Rückforderungsanspruchs beginnt mit der Zahlung.

Abgefragt: `ris.py judikatur "MRG §27"`, `"MRG §27 Abs1"` und `"MRG §27 Abs1 Z3"` (Justiz).
* **OGH RS0069842** (`ECLI:AT:OGH0002:1995:RS0069842`): »Alles, was dem neuen Mieter neben dem Mietzins
  (der einer eigenen Überprüfung nach Maßgabe der in § 37 Abs 1 Z 8 MRG angeführten Kriterien unterliegt)
  abverlangt wird, um die Rechtsstellung eines Mieters zu erlangen, hat den Anforderungen eines
  äquivalenten Leistungsaustausches zu entsprechen.«
* **OGH RS0069942** (`ECLI:AT:OGH0002:1995:RS0069942`): »Rückforderbar nach § 27 Abs 1 Z 3 MRG ist daher
  nur ein Entgelt, das gesetzlich festgelegte Höchstgrenzen übersteigt, und zwar so eindeutig, daß es dazu
  keiner aufwendigen Entscheidungsfindung, insbesondere keiner diffizilen rechtlichen Beurteilung bedarf.
  Das reduziert den Anwendungsbereich des § 27 Abs 1 Z 3 MRG auf Fälle, in denen der Mieter als
  Vermittlungsprovision mehr als das Dreifache des vereinbarten Bruttobestandszinses (§ 19 Abs 1 ImmMV)
  zuzüglich Umsatzsteuer gezahlt hat.«
* **OGH RS0079716** (`ECLI:AT:OGH0002:1995:RS0079716`): »Die Verbotsnorm des § 27 Abs 1 Z 5 MRG ist als Generalklausel zu den in Z 1 bis 4 desselben Absatzes erfassten Sonderfällen gesetzlich verpönter Vereinbarungen konzipiert.« Ob eine solche Vereinbarung sittenwidrig ist, »kann daher immer nur unter
  Bedachtnahme auf den mit dem Verbot bestimmter Vereinbarungen insgesamt verfolgten Zweck des § 27 MRG
  beurteilt werden.«
* **OGH RS0079715** (`ECLI:AT:OGH0002:1995:RS0079715`, Satz 1): »Eine schematische Gleichsetzung jedes vom
  weichenden Mieter dem Vermieter für die Zustimmung zum Mieterwechsel bezahlten Entgelts mit den durch
  § 27 Abs 1 Z 5 MRG unter dem Gesichtspunkt der Sittenwidrigkeit verbotenen Ablösen wird dem
  Regelungszweck der genannten Norm nicht gerecht.«
* **OGH RS0067488** (`ECLI:AT:OGH0002:1985:RS0067488`): Der Anspruch nach § 27 Abs 3 MRG ist kein
  Schadenersatzanspruch, sondern ein besonderer im Gesetz geregelter Kondiktionenanspruch; der Beklagte
  haftet nur für den Betrag, der ihm zugekommen ist.
* **OGH RS0033661** (`ECLI:AT:OGH0002:1989:RS0033661`): Der Rückforderungsanspruch nach § 27 Abs 3 MRG
  schließt in seinem Anwendungsbereich eine Leistungskondiktion nach § 1431 ABGB aus.
* **OGH RS0034044** (`ECLI:AT:OGH0002:1978:RS0034044`): Ein Verzicht auf die Rückforderung einer Ablöse
  ist nur bis zum Wegfall der Zwangslage des Mieters ausgeschlossen.
* **OGH RS0032360** (`ECLI:AT:OGH0002:1964:RS0032360`): »Auf die Rückforderung der Ablöse kann nachträglich
  gültig verzichtet werden zB durch nachträgliches Anerkenntnis der Verpflichtung zur Zahlung der
  vereinbarten Ablöse.«

## Befunde

* **Die Ablöse für Möbel oder die Küche ist nur bis zum Wert des Übernommenen zulässig:** Nach dem
  Wortlaut („ohne gleichwertige Gegenleistung“) und RS0069842 (äquivalenter Leistungsaustausch) ist die
  Zahlung verboten, soweit sie den Wert der übernommenen Sache übersteigt. Das Modell rechnet den
  Überschuss als verbotenen Betrag (Anwendung des Wortlauts, die Aufteilung in „soweit“ steht nicht
  ausdrücklich im Gesetz): `abloese_bis_gegenwert_zulaessig`, `ueberschuss_ist_rueckforderbar`.
* **Wer mehr verlangt, hat nie weniger verbotene Leistung:** `verbotener_betrag_monoton`.
* **Rückforderung nach zehn Jahren, die Strafe bis 15 000 Euro:** Der Rückforderungsanspruch aus Abs 1
  verjährt erst in zehn Jahren, die Mietzinsvorschriften der §§ 15 bis 26 (etwa § 16) verjähren in drei
  (`verjaehrung_abs1_zehn_jahre`); das Höchstmaß der Geldstrafe liegt bei 15 000 Euro und überschreitet
  nie 22 500 Euro (`strafe_nie_ueber_22500`).
* **Der Verzicht auf einen Kündigungsgrund darf nur ausnahmsweise bezahlt werden:** Bei Vertragsabschluss
  für Z 4 und Z 6 des § 30 Abs 2, mit Nachweis der Umstände und höchstens zehn Jahre Hauptmietzins
  (`kuendigungsverzicht_nur_ausnahmsweise`).

## Wertungen (AP 177)

Die beiden Wertungsfelder in `Vereinbarung` sind `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`:
* `Vereinbarung.offenbarUebermaessig` (§ 27 Abs 1 Z 3 MRG: „ein offenbar übermäßiges Entgelt“; früher
  `Bool := false`, vgl. zur Auslegung RS0069942).
* `Vereinbarung.gegenDieGutenSitten` (§ 27 Abs 1 Z 5 MRG: „gegen die guten Sitten Leistungen versprechen
  läßt, die mit dem Mietvertrag in keinem unmittelbaren Zusammenhang stehen“; früher `Bool := false`, vgl.
  RS0079716 und RS0079715).

`verbotenerBetrag` und `zulaessigerBetrag` liefern `Option Nat` (`none`, wenn die Bewertung bei Z 3 oder
Z 5 offen ist und eine positive Leistung vereinbart wurde), `verboten` liefert `Grundlagen.Wertung.Wertung`
(`offen` genau dann, wenn `verbotenerBetrag` `none` liefert: `verboten_offen_iff_betrag_none`). Bei einer
Leistung von `0` Cent steht `verbotenerBetrag = some 0` und `verboten = nein` auch bei offener Wertung fest
(Exaktheit: jede Verfeinerung ergäbe ebenfalls `0` bzw. `nein`). Keine offene Wertung wirkt je wie
„zulässig“ oder „verboten“ (`verbotenerBetrag_bestimmt_bleibt`, `zulaessigerBetrag_bestimmt_bleibt`,
`verboten_mono`, `verboten_bestimmt_bleibt`).

**Verbleibende `Bool`-Felder und ihre Voreinstellungsrichtung:**
* `Vereinbarung.beiAbschlussFuerZ4oderZ6 : Bool := false` (Tatsachenparameter zu § 27 Abs 2 lit b;
  Voreinstellung `false` = streng gegen die Ausnahme, es wird keine Zahlung bei Vertragsabschluss für den
  Verzicht auf Z 4 oder Z 6 angenommen).
* `Vereinbarung.umstaendeNachgewiesen : Bool := false` (Tatsachen- und Beweisparameter zu § 27 Abs 2 lit b:
  „sofern die konkreten Umstände, die für den Mieter schon damals den Abschluß des Mietvertrages ohne einen
  solchen Verzicht sinnlos gemacht hätten, nachgewiesen werden“; enthält mit „sinnlos gemacht hätten“ einen
  wertenden Anteil, hier als Beweislagen-`Bool` belassen; Voreinstellung `false` = streng gegen die
  Ausnahme, ohne Nachweis greift das Verbot nach Z 2).
* Funktionsparameter ohne Voreinstellung: `verjaehrungJahre` (`gegenAbs1`), `strafeObergrenze`
  (`zweimalVorbestraft`).

## Nicht modelliert

* Der Wert der Gegenleistung (Zeitwert der Küche, Marktwert; Parameter `gegenleistung`), Übersiedlungs-
  kosten und § 10-Ersatz nur als Beträge, nicht deren Nachweis.
* Die inhaltliche Ausfüllung von „offenbar übermäßig“ (Z 3), „gegen die guten Sitten“ und „unmittelbaren
  Zusammenhang“ (Z 5) als Wertungsparameter; Maklerprovision nach MaklerG (siehe `MaklerG.Provision`), das
  Verhältnis zu § 17 WGG.
* Gesetzliche Zinsen, die Verjährung im Einzelnen (Beginn, Hemmung bei anhängigem Verfahren), der
  Verzicht auf die Rückforderung nach Wegfall der Zwangslage samt Beweislast beim stillschweigenden
  Verzicht auf die Rückforderung nach § 27 Abs 3 MRG (RS0034044, RS0032360, RS0118822), die
  Ausweisung als Einnahme (Abs 4), die gerichtlichen Strafen nach Abs 6 und 7.
* Die Strafbemessung im Einzelnen (persönliche Verhältnisse, wirtschaftliche Leistungsfähigkeit,
  Ersatzfreiheitsstrafe); das Modell liefert nur die Obergrenze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 MRG (verbotene Ablösen, Rückforderung, Strafe), OGH RS0069842, RS0069942, RS0079716, RS0079715 | `abloese_bis_gegenwert_zulaessig`, `ueberschuss_ist_rueckforderbar`, `verbotener_betrag_monoton`, `strafe_nie_ueber_22500`, `verbotenerBetrag_bestimmt_bleibt`, `zulaessigerBetrag_bestimmt_bleibt`, `verboten_bestimmt_bleibt`, `verboten_offen_iff_betrag_none` (verbleibende `Bool`-Voreinstellungen: Tatsachenparameter `MRG.Abloese.Vereinbarung.beiAbschlussFuerZ4oderZ6` und Beweisparameter `MRG.Abloese.Vereinbarung.umstaendeNachgewiesen` `false` = streng gegen die Ausnahme nach § 27 Abs 2 lit b)

namespace AustrianLawLean.MRG.Abloese

/-- Die Fälle des § 27 Abs 1 MRG (Z 1 bis 5). -/
inductive Art
  /-- Z 1: Leistung des neuen Mieters an den früheren Mieter, den Vermieter oder einen anderen. -/
  | uebernahmeAbloese
  /-- Z 2: Entgelt für den Verzicht auf die Geltendmachung eines Kündigungsgrundes. -/
  | kuendigungsgrundVerzicht
  /-- Z 3: Entgelt für die Vermittlung einer Miete. -/
  | vermittlungsentgelt
  /-- Z 4: Entgelt für die Erteilung oder Vermittlung eines Auftrags für Erhaltungs- oder
      Verbesserungsarbeiten. -/
  | auftragsvermittlung
  /-- Z 5: Sittenwidrige Leistungen ohne unmittelbaren Zusammenhang mit dem Mietvertrag. -/
  | sittenwidrigeLeistung
  deriving DecidableEq, Repr

/-- Eine vereinbarte Leistung (alles in Cent). Die beiden Wertungsmerkmale der Z 3 und Z 5
    (`offenbarUebermaessig`, `gegenDieGutenSitten`) sind `Grundlagen.Wertung.Wertung` mit Voreinstellung
    `offen`. -/
structure Vereinbarung where
  art : Art
  /-- Die vereinbarte Leistung des neuen Mieters (Betroffenen). -/
  leistung : Nat
  /-- Z 1: Wert der gleichwertigen Gegenleistung (Zeitwert der übernommenen Einrichtung). -/
  gegenleistung : Nat := 0
  /-- Z 1: Tatsächliche Übersiedlungskosten (nicht vom Verbot erfasst). -/
  uebersiedlungskosten : Nat := 0
  /-- Z 1: Rückersatz des Aufwands, den der Vermieter dem bisherigen Mieter nach § 10 zu ersetzen hat. -/
  ersatzNachParagraph10 : Nat := 0
  /-- Z 2, Abs 2 lit b: bei Abschluss des Mietvertrags für den Kündigungsgrund Z 4 oder Z 6 gezahlt
      (Tatsachenparameter, Voreinstellung `false` = streng gegen die Ausnahme). -/
  beiAbschlussFuerZ4oderZ6 : Bool := false
  /-- Z 2, Abs 2 lit b: konkrete Umstände, die den Abschluss sonst sinnlos gemacht hätten, nachgewiesen
      (Beweisparameter mit wertendem Anteil, Voreinstellung `false` = streng gegen die Ausnahme). -/
  umstaendeNachgewiesen : Bool := false
  /-- Z 2, Abs 2 lit b: Hauptmietzins für einen Monat. -/
  hauptmietzinsMonat : Nat := 0
  /-- Z 3: Das Entgelt ist offenbar übermäßig (Wertung, Voreinstellung `offen`). -/
  offenbarUebermaessig : Grundlagen.Wertung.Wertung := .offen
  /-- Z 5: Leistung gegen die guten Sitten ohne unmittelbaren Zusammenhang (Wertung, Voreinstellung
      `offen`). -/
  gegenDieGutenSitten : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Vereinbarung`: `v'` verfeinert `v`, wenn die beiden Wertungen verfeinert
    werden und alle übrigen Felder gleich bleiben. -/
def Vereinbarung.Verfeinert (v v' : Vereinbarung) : Prop :=
  v.art = v'.art ∧
  v.leistung = v'.leistung ∧
  v.gegenleistung = v'.gegenleistung ∧
  v.uebersiedlungskosten = v'.uebersiedlungskosten ∧
  v.ersatzNachParagraph10 = v'.ersatzNachParagraph10 ∧
  v.beiAbschlussFuerZ4oderZ6 = v'.beiAbschlussFuerZ4oderZ6 ∧
  v.umstaendeNachgewiesen = v'.umstaendeNachgewiesen ∧
  v.hauptmietzinsMonat = v'.hauptmietzinsMonat ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.offenbarUebermaessig v'.offenbarUebermaessig ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.gegenDieGutenSitten v'.gegenDieGutenSitten

/-- § 27 Abs 2 lit b MRG: Fällt der Verzicht auf einen Kündigungsgrund unter die Ausnahme (bei Abschluss,
    für Z 4 oder Z 6, Umstände nachgewiesen, höchstens der Hauptmietzins für 10 Jahre = 120 Monate)? -/
def verzichtAusnahme (v : Vereinbarung) : Bool :=
  v.beiAbschlussFuerZ4oderZ6 && v.umstaendeNachgewiesen && v.leistung ≤ 120 * v.hauptmietzinsMonat

/-- § 27 Abs 1 MRG: Der verbotene Teil der Leistung in Cent (`none`, wenn bei Z 3 oder Z 5 eine positive
    Leistung vereinbart wurde und die zugehörige Wertung `offen` ist). Bei `leistung = 0` steht `some 0`
    unabhängig von offenen Wertungen fest. Z 1 nur der Teil über Gegenleistung, Übersiedlungskosten und
    § 10-Ersatz; Z 3 und Z 5 die ganze Leistung, wenn offenbar übermäßig bzw. sittenwidrig (`ja`), `some 0`
    bei `nein`, `none` bei `offen` (und `leistung > 0`); Z 4 immer die ganze Leistung; Z 2 die ganze
    Leistung außer in der Ausnahme. -/
def verbotenerBetrag (v : Vereinbarung) : Option Nat :=
  match v.art with
  | .uebernahmeAbloese =>
      some (v.leistung - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10))
  | .kuendigungsgrundVerzicht => some (if verzichtAusnahme v then 0 else v.leistung)
  | .vermittlungsentgelt =>
      if v.leistung == 0 then some 0
      else match v.offenbarUebermaessig with
      | .ja => some v.leistung
      | .nein => some 0
      | .offen => none
  | .auftragsvermittlung => some v.leistung
  | .sittenwidrigeLeistung =>
      if v.leistung == 0 then some 0
      else match v.gegenDieGutenSitten with
      | .ja => some v.leistung
      | .nein => some 0
      | .offen => none

/-- Ist die Vereinbarung (zum Teil) verboten? `ja`, wenn ein positiver verbotener Betrag feststeht;
    `nein`, wenn der verbotene Betrag feststehend `0` ist; `offen`, wenn die Wertung nach Z 3 oder Z 5
    bei positiver Leistung offen ist. -/
def verboten (v : Vereinbarung) : Grundlagen.Wertung.Wertung :=
  match verbotenerBetrag v with
  | some b => Grundlagen.Wertung.Wertung.ofBool (0 < b)
  | none => .offen

/-- § 27 Abs 1 Z 1 MRG: Der zulässige Teil einer Ablöse in Cent (`none`, wenn `verbotenerBetrag`
    offen ist). -/
def zulaessigerBetrag (v : Vereinbarung) : Option Nat :=
  (verbotenerBetrag v).map (fun b => v.leistung - b)

/-- § 27 Abs 3 Satz 3 MRG: Verjährung des Rückforderungsanspruchs in Jahren. `gegenAbs1` ist wahr für
    Leistungen entgegen Abs 1 (zehn Jahre), falsch für Leistungen entgegen §§ 15 bis 26 (drei Jahre). -/
def verjaehrungJahre (gegenAbs1 : Bool) : Nat :=
  if gegenAbs1 then 10 else 3

/-- § 27 Abs 3 Satz 3 MRG: Ist der Rückforderungsanspruch aus einer verbotenen Ablöse (Abs 1) am Tag `antrag` verjährt? Die
    Verjährung beginnt mit der Zahlung (OGH RS0034454, `ECLI:AT:OGH0002:1992:RS0034454`) und dauert zehn Jahre. Hemmung und
    Unterbrechung sind nicht berücksichtigt; an einem Wochenende oder Feiertag am Ende ist die Verschiebung nicht berücksichtigt. Auch die
    Fortlaufshemmung 2020 (COVID-19, 22. März bis 30. April 2020) fehlt: Für Zahlungen davor kann die Frist länger laufen, der Kasten
    ‚spät‘ im Entscheidungsbaum beginnt deshalb mit ‚Offen‘. -/
def rueckforderungVerjaehrt27 (zahlung antrag : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.lt (zahlung.plusJahre (verjaehrungJahre true)) antrag

/-- Grenzfall: Zahlung am 3. März 2026, Antrag bis 3. März 2036 rechtzeitig, am 4. März 2036 nicht mehr. -/
theorem rueckforderung27_grenzen :
    rueckforderungVerjaehrt27 ⟨2026, 3, 3⟩ ⟨2036, 3, 3⟩ = false ∧ rueckforderungVerjaehrt27 ⟨2026, 3, 3⟩ ⟨2036, 3, 4⟩ = true := by decide

/-- § 27 Abs 5 Satz 1 und 2 MRG: Obergrenze der Geldstrafe in Cent. Das Höchstmaß beträgt 15 000 Euro;
    soll die Strafe den Wert der Leistung (bei zweimaliger Vorstrafe das Zweifache) übersteigen und
    reicht das Höchstmaß nicht aus, darf es um die Hälfte überschritten werden (22 500 Euro). Die Strafe
    soll den Wert *übersteigen*: Bei einem Wert (oder Zweifachen) von genau 15 000 Euro kann das Höchstmaß
    von 15 000 Euro ihn nicht übersteigen, deshalb gilt die erhöhte Obergrenze. -/
def strafeObergrenze (wertDerLeistung : Nat) (zweimalVorbestraft : Bool) : Nat :=
  let soll := if zweimalVorbestraft then 2 * wertDerLeistung else wertDerLeistung
  if soll < 1500000 then 1500000 else 2250000

/-! ## Sätze -/

/-- **Satz (bestimmt bleibt bestimmt, `verbotenerBetrag`, AP 177):** Steht der verbotene Betrag fest
    (`some _`), bleibt er bei jeder Verfeinerung der Wertungen gleich. -/
theorem verbotenerBetrag_bestimmt_bleibt {v v' : Vereinbarung} (h : v.Verfeinert v')
    (hb : (verbotenerBetrag v).isSome) : verbotenerBetrag v' = verbotenerBetrag v := by
  obtain ⟨ha, hl, hg, hu, he, hz, hna, hm, ho, hs⟩ := h
  unfold verbotenerBetrag verzichtAusnahme at hb ⊢
  rw [← ha, ← hl, ← hg, ← hu, ← he, ← hz, ← hna, ← hm]
  cases hart : v.art <;> simp only [hart] at hb ⊢
  · cases h0 : (v.leistung == 0) <;> simp only [h0, ↓reduceIte, Bool.false_eq_true] at hb ⊢
    cases w1 : v.offenbarUebermaessig <;> cases w2 : v'.offenbarUebermaessig <;>
      simp_all [Grundlagen.Wertung.Wertung.Verfeinert]
  · cases h0 : (v.leistung == 0) <;> simp only [h0, ↓reduceIte, Bool.false_eq_true] at hb ⊢
    cases w1 : v.gegenDieGutenSitten <;> cases w2 : v'.gegenDieGutenSitten <;>
      simp_all [Grundlagen.Wertung.Wertung.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `zulaessigerBetrag`, AP 177).** -/
theorem zulaessigerBetrag_bestimmt_bleibt {v v' : Vereinbarung} (h : v.Verfeinert v')
    (hb : (zulaessigerBetrag v).isSome) : zulaessigerBetrag v' = zulaessigerBetrag v := by
  have hb' : (verbotenerBetrag v).isSome := by
    unfold zulaessigerBetrag at hb
    cases hv : verbotenerBetrag v <;> simp [hv] at hb ⊢
  have heq := verbotenerBetrag_bestimmt_bleibt h hb'
  unfold zulaessigerBetrag
  rw [heq, h.2.1]

/-- **Satz (Monotonie von `verboten`, AP 177).** -/
theorem verboten_mono {v v' : Vereinbarung} (h : v.Verfeinert v') :
    Grundlagen.Wertung.Wertung.Verfeinert (verboten v) (verboten v') := by
  unfold verboten
  cases hv : verbotenerBetrag v with
  | none => exact Grundlagen.Wertung.Wertung.offen_verfeinert _
  | some b =>
    have heq : verbotenerBetrag v' = some b := by
      rw [verbotenerBetrag_bestimmt_bleibt h (by simp [hv]), hv]
    rw [heq]
    exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (bestimmt bleibt bestimmt, `verboten`, AP 177).** -/
theorem verboten_bestimmt_bleibt {v v' : Vereinbarung} (h : v.Verfeinert v')
    (hb : verboten v ≠ .offen) : verboten v' = verboten v :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (verboten_mono h) hb).symm

/-- **Satz (Zusammenhang zwischen `verboten` und `verbotenerBetrag`, AP 177):** `verboten v` ist genau
    dann `offen`, wenn `verbotenerBetrag v` `none` liefert. -/
theorem verboten_offen_iff_betrag_none (v : Vereinbarung) :
    verboten v = .offen ↔ verbotenerBetrag v = none := by
  unfold verboten
  cases h : verbotenerBetrag v with
  | none => simp
  | some b =>
    cases hb : decide (0 < b) <;> simp [hb, Grundlagen.Wertung.Wertung.ofBool]

/-- § 27 Abs 1 Z 1 MRG: Verlangt der Vormieter höchstens den Wert der übernommenen Sache (samt
    Übersiedlungskosten und § 10-Ersatz), ist nichts verboten. -/
theorem abloese_bis_gegenwert_zulaessig (v : Vereinbarung) (h : v.art = .uebernahmeAbloese)
    (hl : v.leistung ≤ v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10) :
    verbotenerBetrag v = some 0 ∧ verboten v = .nein := by
  have hsub : v.leistung - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10) = 0 := by
    omega
  simp [verbotenerBetrag, verboten, h, hsub, Grundlagen.Wertung.Wertung.ofBool]

/-- § 27 Abs 1 Z 1 und Abs 3 MRG: Übersteigt die Ablöse den Wert, ist der Überschuss verboten und
    rückforderbar, der Rest bleibt gültig. -/
theorem ueberschuss_ist_rueckforderbar (v : Vereinbarung) (h : v.art = .uebernahmeAbloese)
    (hl : v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10 < v.leistung) :
    verbotenerBetrag v = some (v.leistung - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10)) ∧
    zulaessigerBetrag v = some (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10) := by
  simp [verbotenerBetrag, zulaessigerBetrag, h]
  omega

/-- Wer mehr verlangt, hat bei einer Ablöse nach Z 1 nie weniger verbotene Leistung. -/
theorem verbotener_betrag_monoton (v : Vereinbarung) (h : v.art = .uebernahmeAbloese) (mehr : Nat)
    (hm : v.leistung ≤ mehr) :
    ∃ a b, verbotenerBetrag v = some a ∧ verbotenerBetrag { v with leistung := mehr } = some b ∧ a ≤ b := by
  refine ⟨v.leistung - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10),
    mehr - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10), ?_, ?_, ?_⟩
  · simp [verbotenerBetrag, h]
  · simp [verbotenerBetrag, h]
  · omega

/-- § 27 Abs 3 Satz 3 MRG: Verjährung zehn Jahre für Abs 1, drei Jahre für §§ 15 bis 26. -/
theorem verjaehrung_abs1_zehn_jahre :
    verjaehrungJahre true = 10 ∧ verjaehrungJahre false = 3 ∧ verjaehrungJahre false < verjaehrungJahre true := by
  decide

/-- § 27 Abs 5 MRG: Die Obergrenze der Geldstrafe liegt zwischen 15 000 und 22 500 Euro. -/
theorem strafe_nie_ueber_22500 (w : Nat) (b : Bool) :
    1500000 ≤ strafeObergrenze w b ∧ strafeObergrenze w b ≤ 2250000 := by
  unfold strafeObergrenze
  by_cases h : (if b then 2 * w else w) < 1500000 <;> simp [h]

/-- § 27 Abs 1 Z 2 und Abs 2 lit b MRG: Der Verzicht auf einen Kündigungsgrund darf nur bei Abschluss, für
    Z 4 oder Z 6, mit nachgewiesenen Umständen und bis zum Zehnjahresbetrag bezahlt werden; sonst ist die
    ganze Leistung verboten. -/
theorem kuendigungsverzicht_nur_ausnahmsweise (v : Vereinbarung) (h : v.art = .kuendigungsgrundVerzicht)
    (hn : verzichtAusnahme v = false) : verbotenerBetrag v = some v.leistung := by
  simp [verbotenerBetrag, h, hn]

/-! ## Beispiele (Nicht-Leerheit, jede Art) -/

/-- Küche: Vormieter verlangt 2500 Euro, die Küche ist 1500 Euro wert, dazu 200 Euro tatsächliche
    Übersiedlungskosten: 800 Euro sind verboten, 1700 Euro zulässig. Bei 1700 Euro nichts verboten. -/
theorem beispiel_kueche :
    let v : Vereinbarung :=
      { art := .uebernahmeAbloese, leistung := 250000, gegenleistung := 150000
        uebersiedlungskosten := 20000 }
    verbotenerBetrag v = some 80000 ∧ zulaessigerBetrag v = some 170000 ∧ verboten v = .ja ∧
    verboten { v with leistung := 170000 } = .nein ∧ verboten { v with leistung := 100000 } = .nein := by
  decide

/-- Verzicht auf Kündigungsgrund: ohne Ausnahme ganz verboten; mit Ausnahme (bei Abschluss, nachgewiesen,
    bis zehn Jahre Hauptmietzins: bei 500 Euro Monatsmiete höchstens 60 000 Euro) erlaubt, darüber
    ganz verboten. -/
theorem beispiel_verzicht :
    let v : Vereinbarung := { art := .kuendigungsgrundVerzicht, leistung := 5000000 }
    verbotenerBetrag v = some 5000000 ∧
    verboten { v with beiAbschlussFuerZ4oderZ6 := true, umstaendeNachgewiesen := true
                      hauptmietzinsMonat := 50000, leistung := 6000000 } = .nein ∧
    verboten { v with beiAbschlussFuerZ4oderZ6 := true, umstaendeNachgewiesen := true
                      hauptmietzinsMonat := 50000, leistung := 6000001 } = .ja ∧
    verboten { v with beiAbschlussFuerZ4oderZ6 := true, umstaendeNachgewiesen := false
                      hauptmietzinsMonat := 50000, leistung := 100000 } = .ja := by
  decide

/-- Vermittlung, Auftragsvermittlung und sittenwidrige Leistung: ohne Entscheidung der Wertung bei
    positiver Leistung `offen` (und `verbotenerBetrag = none`), bei `leistung = 0` steht `nein` fest. -/
theorem beispiel_weitere_arten :
    verboten { art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := .ja } = .ja ∧
    verboten { art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := .nein } = .nein ∧
    verboten { art := .vermittlungsentgelt, leistung := 100000 } = .offen ∧
    verbotenerBetrag { art := .vermittlungsentgelt, leistung := 100000 } = none ∧
    verboten { art := .vermittlungsentgelt, leistung := 0 } = .nein ∧
    verboten { art := .auftragsvermittlung, leistung := 10000 } = .ja ∧
    verboten { art := .sittenwidrigeLeistung, leistung := 10000, gegenDieGutenSitten := .ja } = .ja ∧
    verboten { art := .sittenwidrigeLeistung, leistung := 10000, gegenDieGutenSitten := .nein } = .nein ∧
    verboten { art := .sittenwidrigeLeistung, leistung := 10000 } = .offen ∧
    verboten { art := .sittenwidrigeLeistung, leistung := 0 } = .nein := by
  decide

/-- Strafe: bis 15 000 Euro; bei Wert von 12 000 Euro ohne Vorstrafen 15 000 Euro, bei zweimaliger
    Vorstrafe (Soll 24 000 Euro) 22 500 Euro. -/
theorem beispiel_strafe :
    strafeObergrenze 1200000 false = 1500000 ∧ strafeObergrenze 1200000 true = 2250000 ∧
    strafeObergrenze 1600000 false = 2250000 ∧
    strafeObergrenze 1499999 false = 1500000 ∧ strafeObergrenze 1500000 false = 2250000 ∧
    strafeObergrenze 750000 true = 2250000 ∧ strafeObergrenze 749999 true = 1500000 := by
  decide

/-- Nicht-Leerheit von `verbotenerBetrag_bestimmt_bleibt`: Bei Übernahmeablöse (Z 1) bleibt der Betrag
    bei Verfeinerung der (hier unerheblichen) Wertungen gleich. -/
example :
    let v : Vereinbarung := { art := .uebernahmeAbloese, leistung := 250000, gegenleistung := 150000 }
    let v' : Vereinbarung := { v with offenbarUebermaessig := .ja }
    verbotenerBetrag v' = verbotenerBetrag v :=
  verbotenerBetrag_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- Nicht-Leerheit von `verbotenerBetrag_bestimmt_bleibt` (Z 3): Bei Vermittlungsentgelt (1 000 Euro)
    entscheidet `offenbarUebermaessig := .ja` den verbotenen Betrag (`some 100000`, statt `some 0` bei
    `.nein` oder `none` bei `.offen`); die Verfeinerung der übrigen noch offenen Wertung
    (`gegenDieGutenSitten`) ändert ihn nicht. -/
example :
    let v : Vereinbarung :=
      { art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := .ja }
    let v' : Vereinbarung := { v with gegenDieGutenSitten := .ja }
    verbotenerBetrag v' = verbotenerBetrag v ∧ verbotenerBetrag v = some 100000 :=
  ⟨verbotenerBetrag_bestimmt_bleibt
     ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _⟩ (by decide),
   by decide⟩

/-- Nicht-Leerheit von `zulaessigerBetrag_bestimmt_bleibt`: Bei `leistung = 0` steht `some 0` auch für
    Z 3 bei offener Wertung fest und bleibt bei Entscheidung `ja`. -/
example :
    let v : Vereinbarung := { art := .vermittlungsentgelt, leistung := 0 }
    let v' : Vereinbarung := { v with offenbarUebermaessig := .ja }
    zulaessigerBetrag v' = zulaessigerBetrag v :=
  zulaessigerBetrag_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- Nicht-Leerheit von `verboten_bestimmt_bleibt`: Bei Z 5 mit `leistung = 0` steht `nein` trotz offener
    Sittenwidrigkeit fest und bleibt bei Entscheidung `ja`. -/
example :
    let v : Vereinbarung := { art := .sittenwidrigeLeistung, leistung := 0 }
    let v' : Vereinbarung := { v with gegenDieGutenSitten := .ja }
    verboten v' = verboten v :=
  verboten_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _⟩ (by decide)

end AustrianLawLean.MRG.Abloese
