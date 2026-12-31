import AustrianLawLean.GSVG.Pflicht
import AustrianLawLean.Grundlagen.Datum

/-!
# GSVG: Beginn und Ende der Pflichtversicherung (§§ 6, 7, 7a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 6 (`NOR40182365`), § 7
(`NOR40182366`), § 7a (`NOR40275050`). § 7a gilt ab 1. Jänner 2026. BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 6 Abs 4 Z 1 GSVG:** „mit dem Tag der Aufnahme der betrieblichen Tätigkeit; hat jedoch der Versicherte die Meldung nicht
  innerhalb der Frist gemäß § 18 erstattet, mit Beginn des Kalenderjahres, in dem die Einkünfte die Grenzen des § 25 Abs. 4
  übersteigen, es sei denn, der Versicherte macht glaubhaft, daß er die betriebliche Tätigkeit zu einem späteren Zeitpunkt
  begonnen hat“.
* **§ 7 Abs 4 Z 1 GSVG:** „hat der Versicherte die Abmeldung nicht innerhalb der Frist gemäß § 18 erstattet, mit dem Ende des
  Kalenderjahres, in dem die Beendigung der betrieblichen Tätigkeiten erfolgt“.
* **§ 7 Abs 3 GSVG:** „spätestens mit dem Tag vor diesem Stichtag; fällt die Pension vor dem Stichtag an, endet die
  Pflichtversicherung mit dem Tag vor dem Anfall der Pension.“
* **§ 7a Satz 1 GSVG:** „endet hinsichtlich dieser Funktion rückwirkend mit dem Ende des Kalendermonats, in den der Zeitpunkt
  fällt, ab dem das Unternehmen mit rechtskräftigem Bescheid nach § 8 SBBG als Scheinunternehmen gilt“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "GSVG §6" --gericht Vwgh` (16 Treffer, die ersten zehn im Text) und `"GSVG §7"` (58 Treffer, die
ersten zehn im Text).
* VwGH 12. 9. 2012, 2009/08/0200 (ECLI:AT:VWGH:2012:2009080200.X01): Die betriebliche Tätigkeit werde aufgenommen, wenn die
  beabsichtigten Leistungen erstmals nach außen zumindest angeboten würden.
* VwGH 5. 6. 2024, Ra 2023/08/0078 (ECLI:AT:VWGH:2024:RA2023080078.L04): Der Erwerb einer Berufsberechtigung allein
  begründe keine Pflichtversicherung nach § 2 Abs 1 Z 4; sie setze auch die Aufnahme der betrieblichen Tätigkeit voraus.
* Derselbe Beschluss (ECLI:AT:VWGH:2024:RA2023080078.L06): Die Endigungstatbestände des § 7 Abs 4 schlössen einander nicht
  aus, sondern ergänzten sich.
* VwGH 9. 6. 2020, Ra 2019/08/0143 (ECLI:AT:VWGH:2020:RA2019080143.L02): Wer eine Versicherung durch Erklärung widerrufe,
  indem er erkläre, die Grenze nicht zu übersteigen, sei bis zum Ende des Monats der Erklärung versichert.
* VwGH 4. 6. 2008, 2005/08/0166 (ECLI:AT:VWGH:2008:2005080166.X02): Beginn und Ende nach Z 3 knüpften an das formale
  Kriterium des Antrags zum Firmenbuch.

## Spannungen

### Berufsberechtigung allein begründet keine Versicherung
**Art:** Einschränkung.
**Wortlaut:** § 6 Abs 4 Z 2: „bei Personen, bei denen die Ausübung der betrieblichen Tätigkeit von einer berufsrechtlichen
Berechtigung abhängt, mit dem Tag der Erlangung der maßgeblichen Berechtigung“.
**Rechtsprechung:** Ra 2023/08/0078 (ECLI:AT:VWGH:2024:RA2023080078.L04): zusätzlich Aufnahme der betrieblichen Tätigkeit.
**Modell:** `beginnBerechtigung` verlangt beides; ohne Aufnahme gibt es keinen Beginn.

**Lesart „frühestens vier Kalendermonate nach dem Ende“ (§ 6 Abs 1 Z 5, Abs 3 Z 6, Abs 4 Z 3):** `viermonatsGrenze` nimmt die
vier vollen Kalendermonate nach dem Ende und beginnt mit dem folgenden Monatsersten.

**Lesart „mit Ablauf des dritten Monates“ (§ 7 Abs 5 Z 2):** Es ist offen, ob drei volle Monate ab Fälligkeit (tagesgenau)
oder das Ende des dritten Kalendermonats nach dem Fälligkeitsmonat gemeint ist; `beitragsverzug` gibt beide Tage aus.

## Befunde

* **Verspätete Anmeldung kann zurückwirken (`spaete_anmeldung`):** Wer sich nach § 2 Abs 1 Z 4 nicht binnen der Frist meldet,
  ist ab dem Beginn des Kalenderjahres versichert, in dem die Einkünfte die Grenze übersteigen, außer er macht einen späteren
  Beginn glaubhaft.
* **Verspätete Abmeldung verlängert bis zum Jahresende (`spaete_abmeldung`).**
* **Stillstand ist keine Beendigung:** nach VwGH Ra 2023/08/0078 (Eingabe `beendigung`).

## Annahmen

(1) Die Funktionen rechnen Beginn und Ende aus den Tagen, die die Aufrufer angeben; ob ein Ereignis stattfand, ist Eingabe.
(2) Mehrere Endigungsgründe: der früheste Tag zählt (`endeNeu`, nach Ra 2023/08/0078).

## Mutationstest

`tools/mutiere.py`: 94 Mutanten, 86 gültig, 79 getötet. Die sieben Überlebenden vertauschen die Argumente von
`spaeterer` oder `frueherer`; sie sind gleichwertig, weil bei gleichen Daten beide Reihenfolgen denselben Tag liefern.
Ohne gültigen Mutanten sind die Funktionen, die den Tag eines Ereignisses unverändert oder nur das Monatsende liefern
(`monatsende`, `beginnGewerblich`, `beginnAusbildung`, `beginnPension`, `beginnLeistungKv`, `endeAmTag`, `endeTeil`).

## Nicht modelliert

* Die Feststellung durch Bescheid, die Zustellung und die Insolvenzdatei selbst (Eingabedaten).
* Der Wegfall nach § 116a Abs 3 (Kindererziehung), nach § 102a Abs 1 und das Kinderbetreuungsgeldgesetz im Einzelnen.

@nicht-modelliert p6/abs2/satz4: Zustellung der Bescheinigung, ohne Einfluss auf Beginn oder Ende
@nicht-modelliert p6/abs2/satz5: Ausschluss eines Rechtsmittels gegen die Bescheinigung, ein Verfahrenssatz

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 7a GSVG, VwGH 2009/08/0200, Ra 2023/08/0078, Ra 2019/08/0143, 2005/08/0166 | `spaete_anmeldung`, `spaete_abmeldung`, `stichtag_kappt`, `schein_ab_2026`

namespace AustrianLawLean.GSVG.BeginnEnde

open AustrianLawLean.Grundlagen (Datum)

/-- Der letzte Tag des Kalendermonats. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Der erste Tag des Kalendermonats. -/
def monatserster (d : Datum) : Datum := ⟨d.jahr, d.monat, 1⟩

/-- Der erste Tag des Folgemonats. -/
def naechsterErster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Der spätere von zwei Tagen. -/
def spaeterer (a b : Datum) : Datum := if a.lt b then b else a

/-- Der frühere von zwei Tagen. -/
def frueherer (a b : Datum) : Datum := if a.lt b then a else b

/-! ## Beginn (§ 6 Abs 1 bis 3 und 5) -/

/-- Anlass des Beginns für die Gruppen nach § 2 Abs 1 Z 1 bis 3, gleich in Kranken- und Pensionsversicherung.
    `tag` ist der im Gesetz genannte Tag. -/
inductive Anlass where
  /-- Z 1: Erlangung der Berechtigung. -/
  | berechtigung (tag : Datum)
  /-- Z 2: Eintritt eines OG- oder KG-Gesellschafters: Antrag auf Eintragung ins Firmenbuch. -/
  | gesellschafterEintritt (antragFirmenbuch : Datum)
  /-- Z 3: Bestellung zum Geschäftsführer: Antrag auf Eintragung ins Firmenbuch. -/
  | gfBestellung (antragFirmenbuch : Datum)
  /-- Z 3: Eintritt eines Geschäftsführers in die Gesellschaft. -/
  | gfEintritt (eintritt : Datum)
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 1 bis 3 und Abs 3 Z 1 bis 3.
    @key p6/abs1/satz1, p6/abs1/z1, p6/abs1/z2, p6/abs1/z3, p6/abs3/satz1, p6/abs3/z1, p6/abs3/z2, p6/abs3/z3 -/
def beginnGewerblich : Anlass → Datum
  | .berechtigung t => t
  | .gesellschafterEintritt a => a
  | .gfBestellung a => a
  | .gfEintritt e => e

/-- § 6 Abs 1 Z 4 und Abs 3 Z 5: Rehabilitationsausbildung: Tag des Beginns der Ausbildung.
    @key p6/abs1/z4, p6/abs3/z5 -/
def beginnAusbildung (beginn : Datum) : Datum := beginn

/-- Frühester Beginn nach Wochengeld (§ 6 Abs 1 Z 5, Abs 3 Z 6, Abs 4 Z 3): vier volle Kalendermonate nach dem Ende
    (Lesart). -/
def viermonatsGrenze (ende : Datum) : Datum := naechsterErster (ende.plusMonate 4)

/-- § 6 Abs 1 Z 5, Abs 3 Z 6 und Abs 4 Z 3: Beginn nach Wegfall eines Ausnahmegrundes. `wegfall` ist der Tag des Wegfalls.
    `wiederaufnahme`: bei Ruhen (§ 4 Abs 1 Z 1) bzw. Unterbrechung (Z 10) mit einer spätestens ab Ende des Wochengeldbezuges
    wirksamen Meldung: der Tag der Wiederaufnahme. `vorEnde`: das Ende der Pflichtversicherung nach § 7, wenn Wochengeld
    für den Zeitraum des § 102a Abs 1 bezogen wird.
    @key p6/abs1/z5, p6/abs3/z6, p6/abs4/z3 -/
def beginnNachWegfall (wegfall : Datum) (wiederaufnahme vorEnde : Option Datum) : Datum :=
  let grund := match wiederaufnahme with
    | some w => monatserster w
    | none => wegfall.folgetag
  match vorEnde with
  | some e => spaeterer grund (viermonatsGrenze e)
  | none => grund

/-- § 6 Abs 1 Z 6: Pensionsbezieher und Übergangsgeld (§ 3 Abs 1 Z 1): Tag des Anfalls der Pension bzw. ab dem das
    Übergangsgeld gebührt.
    @key p6/abs1/z6 -/
def beginnPension (anfall : Datum) : Datum := anfall

/-- § 6 Abs 1 Z 7 und 8: Kinderbetreuungsgeld (gebührt oder ruht nur nach § 6 Abs 1 Z 1 KBGG) und Familienzeitbonus.
    @key p6/abs1/z7, p6/abs1/z8 -/
def beginnLeistungKv (gebuehrtAb : Datum) : Datum := gebuehrtAb

/-- § 6 Abs 2: Bescheinigung über den vorläufigen Beginn der Krankenversicherung: auf Antrag oder in einem Verfahren in
    Sozialrechtssachen, ohne Ausnahmegrund und wenn die Zuerkennung der Pension wahrscheinlich ist (Wertung).
    `true`: die Bescheinigung ist auszustellen; die Versicherung beginnt dann mit dem voraussichtlichen Pensionsanfall.
    @key p6/abs2/satz1, p6/abs2/satz2, p6/abs2/satz3 -/
def bescheinigung (antragOderVerfahren ausnahmegrund wahrscheinlich : Bool) : Bool :=
  antragOderVerfahren && !ausnahmegrund && wahrscheinlich

/-- Anlass des Beginns der Pensionsversicherung bei Teilversicherten (§ 6 Abs 3 Z 4). -/
inductive Teil where
  /-- lit a: Antritt des Präsenz- oder Ausbildungsdienstes. -/
  | wehrdienst (antritt : Datum)
  /-- lit b: Antritt des Zivildienstes. -/
  | zivildienst (antritt : Datum)
  /-- lit c: ab dem Übergangsgeld bezogen wird. -/
  | uebergangsgeld (ab : Datum)
  /-- lit d: Wochengeld, Beginn des Bezuges. -/
  | wochengeld (bezugsbeginn : Datum)
  /-- lit e: Geburt des Kindes. -/
  | geburt (tag : Datum)
  /-- lit e: Annahme an Kindes statt oder Übernahme der Pflege. -/
  | adoption (tag : Datum)
  /-- lit f: ab dem Familienzeitbonus bezogen wird. -/
  | familienzeit (ab : Datum)
  deriving DecidableEq, Repr

/-- § 6 Abs 3 Z 4: Beginn der Pensionsversicherung.
    @key p6/abs3/z4/lita, p6/abs3/z4/litb, p6/abs3/z4/litc, p6/abs3/z4/litd, p6/abs3/z4/lite/satz1
    @key p6/abs3/z4/lite/strich1, p6/abs3/z4/lite/strich2, p6/abs3/z4/litf -/
def beginnTeil : Teil → Datum
  | .wehrdienst a => a
  | .zivildienst a => a
  | .uebergangsgeld a => a
  | .wochengeld b => monatserster b
  | .geburt t => naechsterErster t
  | .adoption t => monatserster t
  | .familienzeit a => a

/-- § 6 Abs 5: Krankenversicherung nach § 3 Abs 1 Z 2: Einlangen der Meldung, frühestens am Tag nach Ablauf der Einsicht in der
    Insolvenzdatei.
    @key p6/abs5 -/
def beginnAntragsfall (meldungEingelangt : Datum) (insolvenzEinsichtBis : Option Datum) : Datum :=
  match insolvenzEinsichtBis with
  | none => meldungEingelangt
  | some e => spaeterer meldungEingelangt e.folgetag

/-! ## Beginn für Neue Selbständige (§ 6 Abs 4) -/

/-- § 6 Abs 4 Z 1: Beginn nach § 2 Abs 1 Z 4. `rechtzeitig`: Meldung innerhalb der Frist des § 18. Sonst Beginn des
    Kalenderjahres `jahrUeberschreiten`, in dem die Einkünfte die Grenzen des § 25 Abs 4 übersteigen, außer ein späterer
    Beginn wird glaubhaft gemacht.
    @key p6/abs4/satz1, p6/abs4/z1 -/
def beginnNeu (aufnahme : Datum) (rechtzeitig : Bool) (jahrUeberschreiten : Nat) (glaubhaftSpaeter : Option Datum) :
    Datum :=
  if rechtzeitig then aufnahme else glaubhaftSpaeter.getD ⟨jahrUeberschreiten, 1, 1⟩

/-- § 6 Abs 4 Z 2: berufsrechtlich gebundene Tätigkeit: Tag der Berechtigung, nach der Rechtsprechung nicht vor der Aufnahme
    der Tätigkeit (`none`: noch nicht aufgenommen, kein Beginn).
    @key p6/abs4/z2 -/
def beginnBerechtigung (berechtigung : Datum) (aufnahme : Option Datum) : Option Datum :=
  aufnahme.map (fun a => spaeterer berechtigung a)

/-- § 6 Abs 4 Z 4: Nach einer Beendigung nach § 7 Abs 4 Z 5 frühestens am Tag nach Ablauf der Einsicht in der Insolvenzdatei.
    @key p6/abs4/z4 -/
def nachInsolvenz (beginn einsichtBis : Datum) : Datum := spaeterer beginn einsichtBis.folgetag

/-! ## Ende (§ 7) -/

/-- § 7 Abs 1 Z 1 bis 3 und Abs 2 Z 1 bis 3: Letzter Tag des Monats, in dem die Berechtigung erlischt, die Löschung beantragt
    wird oder der Gesellschafter ausscheidet.
    @key p7/abs1/satz1, p7/abs1/z1, p7/abs1/z2, p7/abs1/z3, p7/abs2/satz1, p7/abs2/z1, p7/abs2/z2, p7/abs2/z3 -/
def endeGewerblich (ereignis : Datum) : Datum := monatsende ereignis

/-- § 7 Abs 3: Kappung bei Gesellschaftern (Z 2 und 3), wenn am Pensionsstichtag die Gesellschaft bzw. Geschäftsführung
    erloschen ist: spätestens am Tag vor dem Stichtag, bei früherem Pensionsanfall am Tag davor.
    @key p7/abs3 -/
def endeVorStichtag (ende stichtag : Datum) (anfall : Option Datum) (amStichtagErloschen : Bool) : Datum :=
  if !amStichtagErloschen then ende
  else
    let grenze := match anfall with
      | some a => if a.lt stichtag then a else stichtag
      | none => stichtag
    frueherer ende grenze.vortag

/-- § 7 Abs 1 Z 4, 5 und 8, Abs 2 Z 5: Tag der Beendigung der Ausbildung bzw. letzter Tag, für den Kinderbetreuungsgeld oder
    Familienzeitbonus gebührt.
    @key p7/abs1/z4, p7/abs1/z5, p7/abs1/z8, p7/abs2/z5 -/
def endeAmTag (tag : Datum) : Datum := tag

/-- § 7 Abs 1 Z 6: Pension oder Übergangsgeld: Ende des Monats der letzten Auszahlung (oder des Wegfalls des
    Inlandsaufenthalts); die vorläufige Krankenversicherung spätestens mit der Zustellung des abweisenden Bescheides oder
    der rechtskräftigen Beendigung des Verfahrens.
    @key p7/abs1/z6/satz1, p7/abs1/z6/satz2 -/
def endePension (letzteAuszahlung : Datum) (abweisung : Option Datum) : Datum :=
  match abweisung with
  | none => monatsende letzteAuszahlung
  | some a => frueherer (monatsende letzteAuszahlung) a

/-- § 7 Abs 1 Z 7 und Abs 2 Z 6, Abs 4 Z 4: Ende bei Eintritt eines Ausnahmegrundes: Monatsende; bei einer frühestens ab
    Eintritt des Versicherungsfalles der Mutterschaft wirksamen Ruhendmeldung oder Anzeige (Z 1 bzw. 10) das Ende des
    vorangehenden Monats.
    @key p7/abs1/z7, p7/abs2/z6, p7/abs4/z4 -/
def endeAusnahme (eintritt : Datum) (mutterschaftsmeldung : Bool) : Datum :=
  if mutterschaftsmeldung then (monatserster eintritt).vortag else monatsende eintritt

/-- § 7 Abs 2 Z 4: Teilversicherte: mit dem Wegfall des Tatbestandes.
    @key p7/abs2/z4/satz1 -/
def endeTeil (wegfall : Datum) : Datum := wegfall

/-- § 7 Abs 2 Z 4 Satz 2: Wochengeld (§ 3 Abs 3 Z 3a): letzter Tag des Monats vor dem Ende des Bezuges; tritt während des
    Bezuges eine andere Pflichtversicherung ein, vor deren Eintritt.
    @key p7/abs2/z4/satz2 -/
def endeWochengeld (bezugsEnde : Datum) (andereAb : Option Datum) : Datum :=
  let grund := (monatserster bezugsEnde).vortag
  match andereAb with
  | none => grund
  | some a => frueherer grund (monatserster a).vortag

/-- § 7 Abs 4 Z 1: Ende bei Beendigung der betrieblichen Tätigkeit: Monatsende; nicht fristgerecht abgemeldet: Ende des
    Kalenderjahres, außer ein früheres Ende wird glaubhaft gemacht.
    @key p7/abs4/satz1, p7/abs4/z1 -/
def endeBeendigung (beendigung : Datum) (rechtzeitig : Bool) (glaubhaftFrueher : Option Datum) : Datum :=
  if rechtzeitig then monatsende beendigung
  else match glaubhaftFrueher with
    | some f => monatsende f
    | none => ⟨beendigung.jahr, 12, 31⟩

/-- § 7 Abs 4 Z 2, 3 und 5: Ende des Monats, in dem die Berechtigung wegfällt, die Erklärung abgegeben wird, die Grenzen nicht
    zu übersteigen, oder das Insolvenzverfahren mangels Kostendeckung nicht eröffnet oder aufgehoben wird (auch im Ausland).
    @key p7/abs4/z2, p7/abs4/z3, p7/abs4/z5/satz1, p7/abs4/z5/satz2 -/
def endeMonat (ereignis : Datum) : Datum := monatsende ereignis

/-- Mehrere Endigungsgründe: der früheste Tag; der Tod beendet jedenfalls (§ 7 Abs 4 und 5, Schlussteil).
    @key p7/abs4/s1, p7/abs5/s1 -/
def endeNeu (gruende : List Datum) (tod : Option Datum) : Option Datum :=
  match gruende ++ tod.toList with
  | [] => none
  | a :: rest => some (rest.foldl frueherer a)

/-- Beide Tage, wenn § 7 Abs 5 Z 2 den dritten Monat meint. -/
structure Spanne where
  /-- Lesart drei Monate tagesgenau ab Fälligkeit. -/
  tagesgenau : Datum
  /-- Lesart Ende des dritten Kalendermonats nach dem Fälligkeitsmonat. -/
  monatsende : Datum
  deriving DecidableEq, Repr

/-- § 7 Abs 5 Z 1 und 3: Ende der Krankenversicherung nach § 3 Abs 1 Z 2 bei Abmeldung oder Insolvenz.
    @key p7/abs5/satz1, p7/abs5/z1, p7/abs5/z3/satz1, p7/abs5/z3/satz2 -/
def endeAntragsfall (ereignis : Datum) : Datum := monatsende ereignis

/-- § 7 Abs 5 Z 2: Beiträge nicht binnen drei Monaten nach Fälligkeit eingezahlt: Ende mit Ablauf des dritten Monats.
    @key p7/abs5/z2 -/
def beitragsverzug (faellig : Datum) : Spanne :=
  ⟨faellig.plusMonate 3, BeginnEnde.monatsende (faellig.plusMonate 3)⟩

/-! ## Scheinunternehmen (§ 7a) -/

/-- § 7a: Organschaftliche Vertreter und Inhaber eines rechtskräftig festgestellten Scheinunternehmens: Ende mit dem Ende des
    Monats, ab dem das Unternehmen als Scheinunternehmen gilt, oder der späteren Übernahme der Stellung; dieselbe Folge
    für die Unfallversicherung nach § 8 Abs 1 Z 3 lit a ASVG, §§ 14 und 41 sind nicht anwendbar. `none`: vor dem 1. Jänner
    2026 oder keine Feststellung.
    @key p7a/t1/satz1, p7a/t1/satz2, p7a/t1/satz3 -/
def endeSchein (festgestellt : Bool) (giltAb : Datum) (spaetereUebernahme : Option Datum) : Option Datum :=
  if !festgestellt then none
  else
    let t := match spaetereUebernahme with
      | none => giltAb
      | some u => spaeterer giltAb u
    if t.lt ⟨2026, 1, 1⟩ then none else some (monatsende t)

/-! ## Sätze -/

/-- Befund: Wer sich nicht rechtzeitig meldet, ist ab Jahresbeginn versichert (auch vor der Aufnahme), mit glaubhaft gemachtem
    späteren Beginn erst ab dann. -/
theorem spaete_anmeldung :
    beginnNeu ⟨2026, 5, 4⟩ true 2026 none = ⟨2026, 5, 4⟩ ∧
    beginnNeu ⟨2026, 5, 4⟩ false 2026 none = ⟨2026, 1, 1⟩ ∧
    beginnNeu ⟨2026, 5, 4⟩ false 2026 (some ⟨2026, 9, 1⟩) = ⟨2026, 9, 1⟩ := by decide

/-- Befund: Ohne rechtzeitige Abmeldung endet die Versicherung erst mit dem Jahresende. -/
theorem spaete_abmeldung :
    endeBeendigung ⟨2026, 3, 10⟩ true none = ⟨2026, 3, 31⟩ ∧
    endeBeendigung ⟨2026, 3, 10⟩ false none = ⟨2026, 12, 31⟩ ∧
    endeBeendigung ⟨2026, 3, 10⟩ false (some ⟨2026, 2, 5⟩) = ⟨2026, 2, 28⟩ := by decide

/-- Befund: Beim Pensionsstichtag endet die Versicherung spätestens am Tag davor, bei früherem Anfall am Tag vor dem Anfall,
    ohne Erlöschen nicht. -/
theorem stichtag_kappt :
    endeVorStichtag ⟨2026, 8, 31⟩ ⟨2026, 7, 1⟩ none true = ⟨2026, 6, 30⟩ ∧
    endeVorStichtag ⟨2026, 8, 31⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 1⟩) true = ⟨2026, 5, 31⟩ ∧
    endeVorStichtag ⟨2026, 8, 31⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 7, 2⟩) true = ⟨2026, 6, 30⟩ ∧
    endeVorStichtag ⟨2026, 3, 31⟩ ⟨2026, 7, 1⟩ none true = ⟨2026, 3, 31⟩ ∧
    endeVorStichtag ⟨2026, 8, 31⟩ ⟨2026, 7, 1⟩ none false = ⟨2026, 8, 31⟩ := by decide

/-- Befund: § 7a wirkt erst ab 2026 und nur mit Feststellung. -/
theorem schein_ab_2026 :
    endeSchein true ⟨2025, 12, 31⟩ none = none ∧ endeSchein true ⟨2026, 1, 1⟩ none = some ⟨2026, 1, 31⟩ ∧
    endeSchein false ⟨2026, 1, 1⟩ none = none ∧
    endeSchein true ⟨2025, 1, 1⟩ (some ⟨2026, 6, 15⟩) = some ⟨2026, 6, 30⟩ := by decide

example : beginnGewerblich (.berechtigung ⟨2026, 3, 9⟩) = ⟨2026, 3, 9⟩ ∧
    beginnGewerblich (.gesellschafterEintritt ⟨2026, 3, 9⟩) = ⟨2026, 3, 9⟩ ∧
    beginnGewerblich (.gfBestellung ⟨2026, 4, 2⟩) = ⟨2026, 4, 2⟩ ∧
    beginnGewerblich (.gfEintritt ⟨2026, 5, 1⟩) = ⟨2026, 5, 1⟩ := by decide

example : beginnAusbildung ⟨2026, 2, 2⟩ = ⟨2026, 2, 2⟩ ∧ beginnPension ⟨2026, 2, 1⟩ = ⟨2026, 2, 1⟩ ∧
    beginnLeistungKv ⟨2026, 2, 3⟩ = ⟨2026, 2, 3⟩ := by decide

example : beginnNachWegfall ⟨2026, 3, 31⟩ none none = ⟨2026, 4, 1⟩ ∧
    beginnNachWegfall ⟨2026, 3, 10⟩ (some ⟨2026, 3, 15⟩) none = ⟨2026, 3, 1⟩ ∧
    beginnNachWegfall ⟨2026, 3, 10⟩ (some ⟨2026, 3, 15⟩) (some ⟨2025, 11, 30⟩) = ⟨2026, 4, 1⟩ ∧
    beginnNachWegfall ⟨2026, 3, 10⟩ (some ⟨2026, 6, 15⟩) (some ⟨2025, 11, 30⟩) = ⟨2026, 6, 1⟩ := by decide

example : bescheinigung true false true = true ∧ bescheinigung true true true = false ∧
    bescheinigung true false false = false ∧ bescheinigung false false true = false := by decide

example : beginnTeil (.wehrdienst ⟨2026, 3, 2⟩) = ⟨2026, 3, 2⟩ ∧ beginnTeil (.zivildienst ⟨2026, 3, 2⟩) = ⟨2026, 3, 2⟩ ∧
    beginnTeil (.uebergangsgeld ⟨2026, 3, 2⟩) = ⟨2026, 3, 2⟩ ∧ beginnTeil (.wochengeld ⟨2026, 3, 20⟩) = ⟨2026, 3, 1⟩ ∧
    beginnTeil (.geburt ⟨2026, 3, 20⟩) = ⟨2026, 4, 1⟩ ∧ beginnTeil (.geburt ⟨2026, 12, 20⟩) = ⟨2027, 1, 1⟩ ∧
    beginnTeil (.adoption ⟨2026, 3, 20⟩) = ⟨2026, 3, 1⟩ ∧ beginnTeil (.familienzeit ⟨2026, 3, 20⟩) = ⟨2026, 3, 20⟩ := by
  decide

example : beginnAntragsfall ⟨2026, 3, 20⟩ none = ⟨2026, 3, 20⟩ ∧
    beginnAntragsfall ⟨2026, 3, 20⟩ (some ⟨2026, 3, 19⟩) = ⟨2026, 3, 20⟩ ∧
    beginnAntragsfall ⟨2026, 3, 20⟩ (some ⟨2026, 3, 20⟩) = ⟨2026, 3, 21⟩ := by decide

example : beginnBerechtigung ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) = some ⟨2026, 4, 1⟩ ∧
    beginnBerechtigung ⟨2026, 5, 1⟩ (some ⟨2026, 4, 1⟩) = some ⟨2026, 5, 1⟩ ∧
    beginnBerechtigung ⟨2026, 3, 1⟩ none = none ∧ nachInsolvenz ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ := by decide

example : endeGewerblich ⟨2028, 2, 3⟩ = ⟨2028, 2, 29⟩ ∧ endeAmTag ⟨2026, 2, 3⟩ = ⟨2026, 2, 3⟩ ∧
    endePension ⟨2026, 2, 3⟩ none = ⟨2026, 2, 28⟩ ∧ endePension ⟨2026, 2, 3⟩ (some ⟨2026, 2, 10⟩) = ⟨2026, 2, 10⟩ := by decide

example : endeAusnahme ⟨2026, 3, 15⟩ false = ⟨2026, 3, 31⟩ ∧ endeAusnahme ⟨2026, 3, 15⟩ true = ⟨2026, 2, 28⟩ ∧
    endeTeil ⟨2026, 3, 15⟩ = ⟨2026, 3, 15⟩ ∧ endeWochengeld ⟨2026, 6, 20⟩ none = ⟨2026, 5, 31⟩ ∧
    endeWochengeld ⟨2026, 6, 20⟩ (some ⟨2026, 4, 10⟩) = ⟨2026, 3, 31⟩ := by decide

example : endeMonat ⟨2026, 3, 15⟩ = ⟨2026, 3, 31⟩ ∧ endeAntragsfall ⟨2026, 4, 2⟩ = ⟨2026, 4, 30⟩ ∧
    endeNeu [⟨2026, 3, 31⟩, ⟨2026, 2, 28⟩] none = some ⟨2026, 2, 28⟩ ∧
    endeNeu [⟨2026, 3, 31⟩] (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧ endeNeu [] none = none := by decide

example : beitragsverzug ⟨2026, 2, 10⟩ = ⟨⟨2026, 5, 10⟩, ⟨2026, 5, 31⟩⟩ := by decide

end AustrianLawLean.GSVG.BeginnEnde
