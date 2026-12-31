import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# GSVG: Nachentrichtung verjährter und Rückforderung ungebührlicher Beiträge (§§ 40a bis 42)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 40a (`NOR40110407`),
§ 41 (`NOR40252089`), § 42 (`NOR12098517`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 40a Abs 1 GSVG:** „auf Antrag der versicherten Person von dieser nachentrichtet werden, soweit nicht Beiträge im Sinne
  des § 35 rückständig sind“; „bis längstens zum Stichtag“.
* **§ 40a Abs 3 GSVG:** „Einbringungsmaßnahmen bei Nichtzahlung der verjährten Beiträge sind jedoch ausgeschlossen.“
* **§ 41 Abs 1 GSVG:** „Das Recht auf Rückforderung verjährt nach Ablauf von fünf Jahren nach deren Zahlung.“
* **§ 41 Abs 2 GSVG:** „ist für den gesamten Zeitraum ausgeschlossen“; „die Beiträge auf den Bestand oder das Ausmaß des
  Leistungsanspruches von Einfluß waren“.
* **§ 41 Abs 6 GSVG:** „Die Rückforderung ungebührlich entrichteter Beiträge steht dem Versicherten zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: `GSVG § 41`, VwGH, 19 Treffer, die ersten zehn gelesen; `GSVG § 40a`, VwGH, 0 Treffer in den
Rechtssätzen. Justiz, VfGH, BVwG nicht abgefragt.

* VwGH 21. 11. 2001, 97/08/0171 (`ECLI:AT:VWGH:2001:1997080171.X02`): Der Ausschluss wegen einer erbrachten Leistung gilt für
  den ganzen Zeitraum; gemeint ist »die Zeit vom ersten bis zum letzten Monat, für den ein Beitrag ungebührlich entrichtet
  wurde«.
* VwGH 9. 12. 2021, Ra 2020/08/0155 (`ECLI:AT:VWGH:2021:RA2020080155.L04`): Im Fall des § 41 Abs 3 kommt eine Rückerstattung
  durch die SVS »jedenfalls nicht in Betracht«.
* VwGH 30. 12. 2024, Ra 2024/08/0144 (`ECLI:AT:VWGH:2024:RA2024080144.L01`): Die Anrechnung beim Dienstgeber erfolgt »(erst)
  nach deren Überweisung«.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zu § 41 Abs 1 Satz 3:** „unterbrochen“ heißt im Modell, dass nach dem Anerkenntnis oder der Rechtskraft die fünf
Jahre neu beginnen (Unterbrechung im Sinn des ABGB). Die engere Lesart als bloße Hemmung, nach der nur der Rest weiterläuft,
gibt `.offen`, wo beide auseinanderfallen.

## Befunde

* **Fünf Jahre ab Zahlung (`rueckforderung_fuenf_jahre`).**
* **Eine erbrachte Leistung schließt die Rückforderung für den ganzen Zeitraum aus, außer bei bloß zu hoher
  Beitragsgrundlage mit gleichen Leistungen (`rueckforderung_leistung_sperrt`).**
* **Nachzahlen verjährter Pensionsbeiträge bis zum Stichtag, ohne Zwangseinbringung (`nachentrichtung_beispiele`).**

**Annahmen:** (1) Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt, ist offen. (2) Die Aufwertungszahlen
sind Eingaben; das Gesetz sagt nichts zur Rundung.

## Nicht modelliert

@nicht-modelliert p41/abs5: Anfrage des entscheidenden Trägers bei anderen Trägern und der Landesgeschäftsstelle des AMS, ob sie Einwände haben; Verfahrensschritt, der die Sperre des Abs 2 ermittelt, aber nicht ändert

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Siehe Bericht.
-/

-- Modultabelle: §§ 40a bis 42 GSVG, VwGH 97/08/0171, Ra 2020/08/0155 | `rueckforderung_fuenf_jahre`, `rueckforderung_leistung_sperrt`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Nachentrichtung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 40a: Nachentrichtung verjährter Pensionsbeiträge -/

/-- § 40a Abs 1 Satz 1: Nachzahlen kann die versicherte Person auf Antrag nur verjährte Beiträge zur Pensionsversicherung.
    Sind laufende Beiträge nach § 35 rückständig, ist offen, in welchem Umfang („soweit“).
    @key p40a/abs1/satz1 -/
def nachentrichtungMoeglich (pensionsversicherung verjaehrt antrag rueckstandNach35 : Wertung) : Wertung :=
  alle [pensionsversicherung, verjaehrt, antrag, if rueckstandNach35 = .nein then .ja else .offen]

/-- § 40a Abs 1 Satz 2: Der Antrag ist bis längstens zum Stichtag (§ 113 Abs 2 GSVG) zu stellen.
    @key p40a/abs1/satz2 -/
def antragBisStichtag (stichtag antragstag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) stichtag antragstag

/-- § 40a Abs 2: Der nachzuzahlende Betrag ist der ursprüngliche mal dem Produkt der Aufwertungszahlen (in Tausendsteln,
    ab Fälligkeit bis Vorschreibung, ab 2006 nach § 47): als Zähler und Nenner in Cent, ohne Rundung.
    @key p40a/abs2 -/
def nachzuentrichten (betragCent : Nat) (aufwertungszahlen : List Nat) : Nat × Nat :=
  (betragCent * aufwertungszahlen.foldl (· * ·) 1, 1000 ^ aufwertungszahlen.length)

/-- Art der Beitragsschuld. -/
inductive Schuld where
  /-- Nach § 40a nachzuentrichtende verjährte Beiträge. -/
  | nachentrichtet
  /-- Jede andere Beitragsschuld. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 40a Abs 3: Für die Nachentrichtung gelten die Beitragsregeln, Einbringungsmaßnahmen bei Nichtzahlung sind aber
    ausgeschlossen. Für andere Schulden sagt der Satz nichts.
    @key p40a/abs3 -/
def zwangsweiseEinbringung : Schuld → Wertung
  | .nachentrichtet => .nein
  | .sonstige => .offen

theorem nachentrichtung_beispiele :
    nachentrichtungMoeglich ja ja ja nein = ja ∧ nachentrichtungMoeglich ja ja ja ja = offen ∧
    nachentrichtungMoeglich ja ja nein nein = nein ∧ nachentrichtungMoeglich nein ja ja nein = nein ∧
    nachentrichtungMoeglich ja nein ja nein = nein ∧
    antragBisStichtag ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = ja ∧ antragBisStichtag ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ = nein ∧
    antragBisStichtag ⟨2026, 8, 1⟩ ⟨2026, 8, 3⟩ = offen ∧
    nachzuentrichten 100000 [1035, 1063] = (110020500000, 1000000) ∧ nachzuentrichten 100000 [] = (100000, 1) ∧
    zwangsweiseEinbringung .nachentrichtet = nein ∧ zwangsweiseEinbringung .sonstige = offen := by decide +kernel

/-! ## § 41 Abs 1: Rückforderung und Verjährung -/

/-- Ein Verwaltungsverfahren, das zur Ungebührlichkeit führt (§ 41 Abs 1 Satz 3). `ende` ist der Tag des Anerkenntnisses oder
    der Rechtskraft, `none`, solange es läuft. -/
structure Verfahren where
  einleitung : Datum
  ende : Option Datum

/-- § 41 Abs 1 Satz 2 und 3: Ist die Rückforderung am Tag `tag` noch nicht verjährt? Die Frist beträgt fünf Jahre ab der
    Zahlung. Ein Verfahren, das innerhalb dieser Frist eingeleitet wird, unterbricht sie bis zum Anerkenntnis oder zur
    Rechtskraft; danach laufen fünf Jahre neu (Lesart, mit `.offen` zwischen Rest und voller Frist).
    @key p41/abs1/satz2
    @key p41/abs1/satz3 -/
def nichtVerjaehrt (zahlung : Datum) (verfahren : Option Verfahren) (tag : Datum) : Wertung :=
  let fristEnde := zahlung.plusJahre 5
  let grund := inFristVerschiebungOffen (argKalender .offen) fristEnde tag
  match verfahren with
  | none => grund
  | some v =>
    if (inFristVerschiebungOffen (argKalender .offen) fristEnde v.einleitung) = .nein then grund
    else match v.ende with
      | none => .ja
      | some e =>
        let rest := fristEnde.toTag - v.einleitung.toTag
        if tag.le (e.plusTage rest) then .ja
        else if (inFristVerschiebungOffen (argKalender .offen) (e.plusJahre 5) tag) = .nein then .nein
        else .offen

/-- Die Umstände des § 41 Abs 2 und 4. -/
structure Sperre where
  /-- Die Beiträge begründeten eine Formalversicherung. -/
  formalversicherung : Wertung
  /-- Aus der Versicherung wurde im Zeitraum (erster bis letzter ungebührlicher Monat) eine Leistung erbracht. -/
  leistungImZeitraum : Wertung
  /-- Danach wurde eine Leistung zuerkannt, und die Beiträge beeinflussten Bestand oder Ausmaß. -/
  spaeterZuerkanntMitEinfluss : Wertung
  /-- Der Träger konnte nach § 69 AVG neu entscheiden und das zu Unrecht Geleistete zur Gänze zurückfordern. -/
  wiederaufnahmeMitErfolg : Wertung
  /-- Nur zu hohe Beitragsgrundlage oder zu hoher Satz (nicht zur Gänze ungebührlich). -/
  nurZuHoch : Wertung
  /-- Erbracht wurden nur Leistungen, die bei richtiger Höhe im gleichen Ausmaß gebührt hätten. -/
  gleicheLeistungen : Wertung

/-- § 41 Abs 2 und 4: Ist die Rückforderung für den gesamten Zeitraum ausgeschlossen?
    @key p41/abs2/satz1
    @key p41/abs2/satz2
    @key p41/abs4 -/
def ausgeschlossen (s : Sperre) : Wertung :=
  und (oder s.formalversicherung (oder s.leistungImZeitraum
      (und s.spaeterZuerkanntMitEinfluss (nicht s.wiederaufnahmeMitErfolg))))
    (nicht (und s.nurZuHoch s.gleicheLeistungen))

/-- Wer die Rückforderung geltend macht (§ 41 Abs 6). -/
inductive Antragsteller where
  | versicherter
  | andere
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Satz 1 und Abs 6: Zu Ungebühr entrichtete Beiträge können zurückgefordert werden, soweit keine Sperre greift und
    nicht verjährt ist. Die Rückforderung steht dem Versicherten zu; ob sie auch andere (etwa Erben) haben, sagt der Satz nicht.
    @key p41/abs1/satz1
    @key p41/abs6 -/
def rueckforderbar (zuUngebuehr : Wertung) (wer : Antragsteller) (sperre : Sperre) (zahlung : Datum)
    (verfahren : Option Verfahren) (tag : Datum) : Wertung :=
  alle [zuUngebuehr, match wer with | .versicherter => .ja | .andere => .offen, nicht (ausgeschlossen sperre),
    nichtVerjaehrt zahlung verfahren tag]

/-- Keine Sperre. -/
def keineSperre : Sperre := ⟨nein, nein, nein, nein, nein, nein⟩

/-- Grenze der Verjährung: am letzten Tag nach fünf Jahren noch, am Tag danach nicht; ein laufendes Verfahren hält sie offen;
    nach dessen Ende ist der alte Rest sicher, die neue volle Frist offen. -/
theorem rueckforderung_fuenf_jahre :
    rueckforderbar ja .versicherter keineSperre ⟨2021, 3, 10⟩ none ⟨2026, 3, 10⟩ = ja ∧
    rueckforderbar ja .versicherter keineSperre ⟨2021, 3, 10⟩ none ⟨2026, 3, 11⟩ = nein ∧
    rueckforderbar ja .versicherter keineSperre ⟨2021, 3, 10⟩ (some ⟨⟨2025, 3, 10⟩, none⟩) ⟨2030, 1, 1⟩ = ja ∧
    rueckforderbar ja .versicherter keineSperre ⟨2021, 3, 10⟩ (some ⟨⟨2026, 3, 11⟩, none⟩) ⟨2030, 1, 1⟩ = nein ∧
    nichtVerjaehrt ⟨2021, 3, 10⟩ (some ⟨⟨2026, 3, 10⟩, some ⟨2027, 3, 10⟩⟩) ⟨2027, 3, 10⟩ = ja ∧
    nichtVerjaehrt ⟨2021, 3, 10⟩ (some ⟨⟨2026, 3, 10⟩, some ⟨2027, 3, 10⟩⟩) ⟨2027, 3, 11⟩ = offen ∧
    nichtVerjaehrt ⟨2021, 3, 10⟩ (some ⟨⟨2026, 3, 10⟩, some ⟨2027, 3, 10⟩⟩) ⟨2032, 3, 10⟩ = offen ∧
    nichtVerjaehrt ⟨2021, 3, 10⟩ (some ⟨⟨2026, 3, 10⟩, some ⟨2027, 3, 10⟩⟩) ⟨2032, 3, 11⟩ = nein ∧
    nichtVerjaehrt ⟨2021, 3, 10⟩ (some ⟨⟨2025, 3, 10⟩, some ⟨2026, 3, 10⟩⟩) ⟨2027, 3, 10⟩ = ja ∧
    rueckforderbar nein .versicherter keineSperre ⟨2025, 1, 2⟩ none ⟨2026, 1, 2⟩ = nein ∧
    rueckforderbar ja .andere keineSperre ⟨2025, 1, 2⟩ none ⟨2026, 1, 2⟩ = offen := by decide +kernel

/-- Die Sperre: Formalversicherung oder Leistung sperren, die spätere Zuerkennung nur ohne erfolgreiche Wiederaufnahme; bei
    bloß zu hoher Grundlage und gleichen Leistungen sperrt nichts. -/
theorem rueckforderung_leistung_sperrt :
    ausgeschlossen keineSperre = nein ∧ ausgeschlossen { keineSperre with formalversicherung := ja } = ja ∧
    ausgeschlossen { keineSperre with leistungImZeitraum := ja } = ja ∧
    ausgeschlossen { keineSperre with spaeterZuerkanntMitEinfluss := ja } = ja ∧
    ausgeschlossen { keineSperre with spaeterZuerkanntMitEinfluss := ja, wiederaufnahmeMitErfolg := ja } = nein ∧
    ausgeschlossen { keineSperre with leistungImZeitraum := ja, nurZuHoch := ja, gleicheLeistungen := ja } = nein ∧
    ausgeschlossen { keineSperre with leistungImZeitraum := ja, nurZuHoch := ja } = ja ∧
    ausgeschlossen { keineSperre with leistungImZeitraum := ja, gleicheLeistungen := ja } = ja ∧
    ausgeschlossen { keineSperre with leistungImZeitraum := offen } = offen := by decide

/-! ## § 41 Abs 3: Wechsel in die Pflichtversicherung nach dem ASVG -/

/-- Die Folge für die GSVG-Beitragsgrundlage des Zeitraums. -/
inductive Grundlage where
  /-- Keine Pflichtversicherung nach dem GSVG festzustellen. -/
  | keinePflicht
  /-- Die Grundlage nach §§ 25, 26 in Cent, um die ASVG-Grundlage vermindert. -/
  | vermindert (cent : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 41 Abs 3 Z 1 und 2: Wird für eine Tätigkeit nachträglich die ASVG-Pflichtversicherung festgestellt, ist ohne
    selbständige Erwerbstätigkeit im Zeitraum keine GSVG-Pflicht festzustellen, sonst die Grundlage um die ASVG-Grundlagen
    (allgemeine und Sonderzahlungen) zu vermindern (nicht unter null: Annahme).
    @key p41/abs3/satz1
    @key p41/abs3/z1
    @key p41/abs3/z2 -/
def nachWechsel (selbstaendigTaetig : Wertung) (gsvgBgl asvgAllgemein asvgSonderzahlung : Nat) : Grundlage :=
  match selbstaendigTaetig with
  | .nein => .keinePflicht
  | .ja => .vermindert (gsvgBgl - (asvgAllgemein + asvgSonderzahlung))
  | .offen => .offen

/-- § 41 Abs 3 Schlussteil Satz 1 bis 3: Die aus diesem Grund zu Ungebühr entrichteten Beiträge gehen an den
    Krankenversicherungsträger (Abs 1 gilt nicht), werden auf die geschuldeten angerechnet; den Überschuss bekommt die
    versicherte Person. Ergebnis: noch offene Schuld und Erstattung in Cent.
    @key p41/abs3/s1/satz1
    @key p41/abs3/s1/satz2
    @key p41/abs3/s1/satz3 -/
def anrechnenNachWechsel (ueberwiesen geschuldet : Nat) : Nat × Nat := (geschuldet - ueberwiesen, ueberwiesen - geschuldet)

theorem gsvg_wechsel_beispiele :
    nachWechsel nein 500000 100000 0 = .keinePflicht ∧ nachWechsel ja 500000 100000 20000 = .vermindert 380000 ∧
    nachWechsel ja 100000 150000 0 = .vermindert 0 ∧ nachWechsel offen 500000 100000 0 = .offen ∧
    anrechnenNachWechsel 90000 60000 = (0, 30000) ∧ anrechnenNachWechsel 50000 60000 = (10000, 0) := by decide

/-! ## § 42: Verzugszinsen und Verwaltungskostenersätze -/

/-- Posten, für den die Regeln über Eintreibung, Sicherung, Verjährung und Rückforderung gelten sollen. -/
inductive Posten where
  | beitrag
  | verzugszinsen
  | verwaltungskostenersatz
  | sonstige
  deriving DecidableEq, Repr

/-- § 42: Gelten die Bestimmungen über Eintreibung, Sicherung, Verjährung und Rückforderung von Beiträgen für den Posten?
    Für Verzugszinsen und Verwaltungskostenersätze entsprechend; für anderes sagt der Satz nichts.
    @key p42/t1 -/
def beitragsregelnGelten : Posten → Wertung
  | .beitrag | .verzugszinsen | .verwaltungskostenersatz => .ja
  | .sonstige => .offen

theorem zinsen_wie_beitraege :
    beitragsregelnGelten .verzugszinsen = ja ∧ beitragsregelnGelten .verwaltungskostenersatz = ja ∧
    beitragsregelnGelten .beitrag = ja ∧ beitragsregelnGelten .sonstige = offen := by decide

end AustrianLawLean.GSVG.Nachentrichtung
