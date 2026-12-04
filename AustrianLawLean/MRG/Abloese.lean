/-!
# Verbotene Ablösen und Vereinbarungen (§ 27 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MRG § 27 (`NOR40021888`). Gesetzesnummer 10002531.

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

Abgefragt: `ris.py judikatur "MRG §27"` (Justiz).
* **OGH RS0069842** (`ECLI:AT:OGH0002:1995:RS0069842`): „Alles, was dem neuen Mieter neben dem Mietzins
  (der einer eigenen Überprüfung nach Maßgabe der in § 37 Abs 1 Z 8 MRG angeführten Kriterien unterliegt)
  abverlangt wird, um die Rechtsstellung eines Mieters zu erlangen, hat den Anforderungen eines
  äquivalenten Leistungsaustausches zu entsprechen.“
* **OGH RS0067488** (`ECLI:AT:OGH0002:1985:RS0067488`): Der Anspruch nach § 27 Abs 3 MRG ist kein
  Schadenersatzanspruch, sondern ein besonderer im Gesetz geregelter Kondiktionenanspruch; der Beklagte
  haftet nur für den Betrag, der ihm zugekommen ist.
* **OGH RS0033661** (`ECLI:AT:OGH0002:1989:RS0033661`): Der Rückforderungsanspruch nach § 27 Abs 3 MRG
  schließt in seinem Anwendungsbereich eine Leistungskondiktion nach § 1431 ABGB aus.
* **OGH RS0034044** (`ECLI:AT:OGH0002:1978:RS0034044`): Ein Verzicht auf die Rückforderung einer Ablöse
  ist nur bis zum Wegfall der Zwangslage des Mieters ausgeschlossen.
* **OGH RS0032360** (`ECLI:AT:OGH0002:1964:RS0032360`): Auf die Rückforderung der Ablöse kann nachträglich
  gültig verzichtet werden, etwa durch nachträgliches Anerkenntnis der Verpflichtung zur Zahlung der
  vereinbarten Ablöse.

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

## Nicht modelliert

* Der Wert der Gegenleistung (Zeitwert der Küche, Marktwert; Parameter `gegenleistung`), Übersiedlungs-
  kosten und § 10-Ersatz nur als Beträge, nicht deren Nachweis.
* „Offenbar übermäßig“ (Z 3), „gegen die guten Sitten“ und „unmittelbaren Zusammenhang“ (Z 5) als
  Parameter; Maklerprovision nach MaklerG (siehe `MaklerG.Provision`), das Verhältnis zu § 17 WGG.
* Gesetzliche Zinsen, die Verjährung im Einzelnen (Beginn, Hemmung bei anhängigem Verfahren), der
  Verzicht auf die Rückforderung nach Wegfall der Zwangslage (RS0034044, RS0032360, RS0118822), die
  Ausweisung als Einnahme (Abs 4), die gerichtlichen Strafen nach Abs 6 und 7.
* Die Strafbemessung im Einzelnen (persönliche Verhältnisse, wirtschaftliche Leistungsfähigkeit,
  Ersatzfreiheitsstrafe); das Modell liefert nur die Obergrenze.

Keine Rechtsauskunft. Siehe README.
-/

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

/-- Eine vereinbarte Leistung (alles in Cent). -/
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
  /-- Z 2, Abs 2 lit b: bei Abschluss des Mietvertrags für den Kündigungsgrund Z 4 oder Z 6 gezahlt. -/
  beiAbschlussFuerZ4oderZ6 : Bool := false
  /-- Z 2, Abs 2 lit b: konkrete Umstände, die den Abschluss sonst sinnlos gemacht hätten, nachgewiesen. -/
  umstaendeNachgewiesen : Bool := false
  /-- Z 2, Abs 2 lit b: Hauptmietzins für einen Monat. -/
  hauptmietzinsMonat : Nat := 0
  /-- Z 3: Das Entgelt ist offenbar übermäßig. -/
  offenbarUebermaessig : Bool := false
  /-- Z 5: Leistung gegen die guten Sitten ohne unmittelbaren Zusammenhang. -/
  gegenDieGutenSitten : Bool := false
  deriving DecidableEq, Repr

/-- § 27 Abs 2 lit b MRG: Fällt der Verzicht auf einen Kündigungsgrund unter die Ausnahme (bei Abschluss,
    für Z 4 oder Z 6, Umstände nachgewiesen, höchstens der Hauptmietzins für 10 Jahre = 120 Monate)? -/
def verzichtAusnahme (v : Vereinbarung) : Bool :=
  v.beiAbschlussFuerZ4oderZ6 && v.umstaendeNachgewiesen && v.leistung ≤ 120 * v.hauptmietzinsMonat

/-- § 27 Abs 1 MRG: Der verbotene Teil der Leistung in Cent (Z 1 nur der Teil über Gegenleistung,
    Übersiedlungskosten und § 10-Ersatz; Z 3 und Z 5 die ganze Leistung, wenn offenbar übermäßig bzw.
    sittenwidrig; Z 4 immer die ganze Leistung; Z 2 die ganze Leistung außer in der Ausnahme). -/
def verbotenerBetrag (v : Vereinbarung) : Nat :=
  match v.art with
  | .uebernahmeAbloese => v.leistung - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10)
  | .kuendigungsgrundVerzicht => if verzichtAusnahme v then 0 else v.leistung
  | .vermittlungsentgelt => if v.offenbarUebermaessig then v.leistung else 0
  | .auftragsvermittlung => v.leistung
  | .sittenwidrigeLeistung => if v.gegenDieGutenSitten then v.leistung else 0

/-- Ist die Vereinbarung (zum Teil) verboten? -/
def verboten (v : Vereinbarung) : Bool :=
  0 < verbotenerBetrag v

/-- § 27 Abs 1 Z 1 MRG: Der zulässige Teil einer Ablöse in Cent. -/
def zulaessigerBetrag (v : Vereinbarung) : Nat :=
  v.leistung - verbotenerBetrag v

/-- § 27 Abs 3 Satz 3 MRG: Verjährung des Rückforderungsanspruchs in Jahren. `gegenAbs1` ist wahr für
    Leistungen entgegen Abs 1 (zehn Jahre), falsch für Leistungen entgegen §§ 15 bis 26 (drei Jahre). -/
def verjaehrungJahre (gegenAbs1 : Bool) : Nat :=
  if gegenAbs1 then 10 else 3

/-- § 27 Abs 5 Satz 1 und 2 MRG: Obergrenze der Geldstrafe in Cent. Das Höchstmaß beträgt 15 000 Euro;
    soll die Strafe den Wert der Leistung (bei zweimaliger Vorstrafe das Zweifache) übersteigen und
    reicht das Höchstmaß nicht aus, darf es um die Hälfte überschritten werden (22 500 Euro). Die Strafe
    soll den Wert *übersteigen*: Bei einem Wert (oder Zweifachen) von genau 15 000 Euro kann das Höchstmaß
    von 15 000 Euro ihn nicht übersteigen, deshalb gilt die erhöhte Obergrenze. -/
def strafeObergrenze (wertDerLeistung : Nat) (zweimalVorbestraft : Bool) : Nat :=
  let soll := if zweimalVorbestraft then 2 * wertDerLeistung else wertDerLeistung
  if soll < 1500000 then 1500000 else 2250000

/-! ## Sätze -/

/-- § 27 Abs 1 Z 1 MRG: Verlangt der Vormieter höchstens den Wert der übernommenen Sache (samt
    Übersiedlungskosten und § 10-Ersatz), ist nichts verboten. -/
theorem abloese_bis_gegenwert_zulaessig (v : Vereinbarung) (h : v.art = .uebernahmeAbloese)
    (hl : v.leistung ≤ v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10) :
    verbotenerBetrag v = 0 ∧ verboten v = false := by
  simp [verbotenerBetrag, verboten, h]; omega

/-- § 27 Abs 1 Z 1 und Abs 3 MRG: Übersteigt die Ablöse den Wert, ist der Überschuss verboten und
    rückforderbar, der Rest bleibt gültig. -/
theorem ueberschuss_ist_rueckforderbar (v : Vereinbarung) (h : v.art = .uebernahmeAbloese)
    (hl : v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10 < v.leistung) :
    verbotenerBetrag v = v.leistung - (v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10) ∧
    zulaessigerBetrag v = v.gegenleistung + v.uebersiedlungskosten + v.ersatzNachParagraph10 := by
  simp [verbotenerBetrag, zulaessigerBetrag, h]; omega

/-- Wer mehr verlangt, hat bei einer Ablöse nach Z 1 nie weniger verbotene Leistung. -/
theorem verbotener_betrag_monoton (v : Vereinbarung) (h : v.art = .uebernahmeAbloese) (mehr : Nat)
    (hm : v.leistung ≤ mehr) :
    verbotenerBetrag v ≤ verbotenerBetrag { v with leistung := mehr } := by
  simp [verbotenerBetrag, h]; omega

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
    (hn : verzichtAusnahme v = false) : verbotenerBetrag v = v.leistung := by
  simp [verbotenerBetrag, h, hn]

/-! ## Beispiele (Nicht-Leerheit, jede Art) -/

/-- Küche: Vormieter verlangt 2500 Euro, die Küche ist 1500 Euro wert, dazu 200 Euro tatsächliche
    Übersiedlungskosten: 800 Euro sind verboten, 1700 Euro zulässig. Bei 1700 Euro nichts verboten. -/
theorem beispiel_kueche :
    let v : Vereinbarung :=
      { art := .uebernahmeAbloese, leistung := 250000, gegenleistung := 150000
        uebersiedlungskosten := 20000 }
    verbotenerBetrag v = 80000 ∧ zulaessigerBetrag v = 170000 ∧ verboten v = true ∧
    verboten { v with leistung := 170000 } = false ∧ verboten { v with leistung := 100000 } = false := by
  decide

/-- Verzicht auf Kündigungsgrund: ohne Ausnahme ganz verboten; mit Ausnahme (bei Abschluss, nachgewiesen,
    bis zehn Jahre Hauptmietzins: bei 500 Euro Monatsmiete höchstens 60 000 Euro) erlaubt, darüber
    ganz verboten. -/
theorem beispiel_verzicht :
    let v : Vereinbarung := { art := .kuendigungsgrundVerzicht, leistung := 5000000 }
    verbotenerBetrag v = 5000000 ∧
    verboten { v with beiAbschlussFuerZ4oderZ6 := true, umstaendeNachgewiesen := true
                      hauptmietzinsMonat := 50000, leistung := 6000000 } = false ∧
    verboten { v with beiAbschlussFuerZ4oderZ6 := true, umstaendeNachgewiesen := true
                      hauptmietzinsMonat := 50000, leistung := 6000001 } = true ∧
    verboten { v with beiAbschlussFuerZ4oderZ6 := true, umstaendeNachgewiesen := false
                      hauptmietzinsMonat := 50000, leistung := 100000 } = true := by
  decide

/-- Vermittlung, Auftragsvermittlung und sittenwidrige Leistung. -/
theorem beispiel_weitere_arten :
    verboten { art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := true } = true ∧
    verboten { art := .vermittlungsentgelt, leistung := 100000 } = false ∧
    verboten { art := .auftragsvermittlung, leistung := 10000 } = true ∧
    verboten { art := .sittenwidrigeLeistung, leistung := 10000, gegenDieGutenSitten := true } = true ∧
    verboten { art := .sittenwidrigeLeistung, leistung := 10000 } = false := by
  decide

/-- Strafe: bis 15 000 Euro; bei Wert von 12 000 Euro ohne Vorstrafen 15 000 Euro, bei zweimaliger
    Vorstrafe (Soll 24 000 Euro) 22 500 Euro. -/
theorem beispiel_strafe :
    strafeObergrenze 1200000 false = 1500000 ∧ strafeObergrenze 1200000 true = 2250000 ∧
    strafeObergrenze 1600000 false = 2250000 ∧
    strafeObergrenze 1499999 false = 1500000 ∧ strafeObergrenze 1500000 false = 2250000 ∧
    strafeObergrenze 750000 true = 2250000 ∧ strafeObergrenze 749999 true = 1500000 := by
  decide

end AustrianLawLean.MRG.Abloese
