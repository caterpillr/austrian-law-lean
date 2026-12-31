import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Sonderurlaub, Karenzurlaub, Pflegefreistellung, Familienhospiz und Frühkarenzurlaub

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
27. Dezember 2026.

**§ 30 GVBG (LST40027526, in Kraft seit 1. März 2015).** Abs 1: Sonderurlaub „kann“ gewährt werden. Abs 2: zur Pflege oder
Betreuung eines „im gemeinsamen Haushalt lebenden behinderten Kindes, Wahl-, oder Pflegekindes“ mit erhöhter Familienbeihilfe
„im Ausmaß von bis zu fünf Arbeitstagen im Kalenderjahr zu gewähren.“ Abs 3: volle Bezüge. Abs 4: „Der Sonderurlaub darf nur
gewährt werden, wenn keine zwingenden dienstlichen Erfordernisse entgegenstehen“ und darf „die dem Anlass angemessene Dauer
nicht übersteigen.“ Abs 5: Ein Sonderurlaub, „der ununterbrochen mehr als drei Monate dauern soll, bedarf der Zustimmung des
Gemeinderates.“

**§ 30a GVBG (LST40027527, in Kraft seit 20. August 2002).** Abs 1: Karenzurlaub unter Entfall der Bezüge „kann“ gewährt
werden, „sofern nicht zwingende dienstliche Gründe entgegenstehen.“ Abs 4: mehr als drei Monate nur mit Zustimmung des
Gemeinderates. Abs 5: Nicht berücksichtigte Zeit ist „auf Antrag zur Hälfte für die Vorrückung anzurechnen; die Anrechnung
wird mit dem auf die Antragstellung folgenden Monatsersten wirksam.“

**§ 30b GVBG (LST40030908, in Kraft seit 16. Juni 2023).** Abs 1 Z 4 lit a: Begleitung beim stationären Aufenthalt, „sofern das
Kind das zehnte Lebensjahr noch nicht vollendet hat“. Abs 2: nahe Angehörige sind Ehegattin oder Ehegatte, Verwandte in gerader
Linie, „Geschwister, Stief-, Wahl- und Pflegekinder sowie die Person“ in Lebensgemeinschaft; „Als Kinder im Sinne des Abs. 1
Z 1 und 2 sind Personen zu verstehen, die das 18. Lebensjahr noch nicht vollendet haben.“ (seit 31. Dezember 2026 „Z 1 und 3“,
LGBl. Nr. 126/2026, Art 3 Z 2, § 43 Abs 25: Die Altersgrenze gilt dann auch für die Betreuung nach Z 3.) Abs 3: je Kalenderjahr höchstens das
„Ausmaß der auf eine Woche entfallenden dienstplanmäßigen Dienstzeit“. Abs 4: darüber hinaus eine weitere Woche, wenn der
Anspruch nach Abs 1 „verbraucht“ ist, für das erkrankte Kind, „das das zwölfte Lebensjahr noch nicht überschritten hat“, oder
für das behinderte Kind mit erhöhter Familienbeihilfe. Abs 5: Bei Änderung der Wochendienstzeit ist Verbrauchtes umzurechnen;
„Bruchteile von Stunden sind hierbei auf volle Stunden aufzurunden.“ Abs 8: eigenes erkranktes Kind (Wahl- oder Pflegekind)
auch ohne gemeinsamen Haushalt; Abs 8a: erkrankter Elternteil, Ehepartnerin oder Ehepartner, eingetragene Partnerin oder
eingetragener Partner auch ohne gemeinsamen Haushalt.

**§ 30c GVBG (LST40027529, Text seit 25. September 2010).** Abs 1: Sterbebegleitung für „einen bestimmten, drei Monate nicht
übersteigenden Zeitraum“; Verlängerung, „wobei die Gesamtdauer der Maßnahmen pro Anlassfall sechs Monate nicht überschreiten
darf.“ Abs 3: Entscheidung binnen fünf, über die Verlängerung binnen zehn Arbeitstagen. Abs 4: schwerst erkrankte Kinder im
gemeinsamen Haushalt: zunächst „fünf Monate nicht übersteigend“, Gesamtdauer nicht über „neun Monate“.

**§ 31a GVBG (LST40030910, in Kraft seit 16. Juni 2023).** Abs 1: Frühkarenzurlaub „bis längstens zum Ende des
Beschäftigungsverbotes der Mutter“ im „Ausmaß von bis zu vier Wochen“, wenn mit der Mutter in Ehe, eingetragener Partnerschaft
oder Lebensgemeinschaft und im gemeinsamen Haushalt mit Kind und Mutter „und keine wichtigen dienstlichen Interessen
entgegenstehen“. Abs 2: eingetragene Partnerschaft oder gleichgeschlechtliche Lebensgemeinschaft: „bis zur Vollendung des
dritten Lebensmonats“ 28 bis 31 aufeinanderfolgende Tage. Abs 3: Annahme an Kindes statt oder unentgeltliche Pflege eines
Kindes, „welches das zweite Lebensjahr noch nicht vollendet hat“: vier Wochen ab diesem Tag. Abs 4: Bekanntgabe „spätestens
zwei Monate vor dem voraussichtlichen Geburtstermin bzw. spätestens am Tag der Annahme“.

**Geltungsbereich (§ 1, § 1b):** Gemeinden der Steiermark ohne Städte mit eigenem Statut; die genannten Bestimmungen für Ehegatten gelten sinngemäß für eingetragene Partnerschaften. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Tag, seit dem die oben genannte Fassung gilt, `none`: §§ 30 ab 1. März 2015 (§ 43 Abs 15
Z 1 GVBG), § 30a ab 20. August 2002 (§ 43 Abs 11), § 30b ab 16. Juni 2023 (§ 43 Abs 20), § 30c ab 25. September 2010 (§ 43
Abs 14; seither unveränderter Text), § 31a ab 16. Juni 2023 (§ 43 Abs 20). Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Sonderurlaub zur Pflege (§ 30 Abs 2 und 4):** Abs 2 sagt „ist … zu gewähren“, Abs 4 verlangt für „den Sonderurlaub“, dass
  keine zwingenden dienstlichen Erfordernisse entgegenstehen. Stehen solche entgegen, ist für Abs 2 `offen`, ob der Anspruch
  dennoch besteht.
* **Zwölftes Lebensjahr (§ 30b Abs 4):** „noch nicht überschritten“ ist nicht „noch nicht vollendet“. Bis zum Tag vor dem
  zwölften Geburtstag `ja`, ab dem dreizehnten Geburtstag `nein`, dazwischen `offen`.
* **Nahe Angehörige (§ 30c Abs 1):** Der Text verweist auf „§ 30b Abs. 1“; umschrieben sind die nahen Angehörigen in § 30b
  Abs 2. Das Modell nimmt die Zugehörigkeit als Eingabe (`hospizAnlass`).
* **Zweite Woche ohne Haushalt (§ 30b Abs 4 und 8):** Abs 8 gibt den Anspruch nach Abs 4 auch ohne gemeinsamen Haushalt, aber
  nur für das eigene erkrankte Kind; für das behinderte, nicht erkrankte Kind bleibt der Haushalt nötig.
* **Vorrückung (§ 30a Abs 5):** Die Hälfte wird in halben Tagen gerechnet (`Nat` in Tagen; bei ungeraden Zeiten bleibt ein
  halber Tag, den das Gesetz nicht rundet).
* **Frist „zwei Monate vor“ (§ 31a Abs 4):** Fällt der Tag auf keinen Werktag oder gibt es den Monatstag nicht, ist `offen`
  zwischen dem vorangehenden Werktag und dem rechnerischen Tag.

## Befunde

* **Höchstens zwei Wochen Pflegefreistellung (`stmk_pflege_nie_mehr_als_zwei_wochen`):** Bei keiner Wochendienstzeit und
  keinem Grund gibt das Modell mehr als zwei Wochenausmaße im Kalenderjahr.
* **Frühkarenz nur bis zum Ende des Beschäftigungsverbots (`stmk_fruehkarenz_nach_verbot`):** Ein Frühkarenzurlaub nach Abs 1,
  der nach dem Ende des Beschäftigungsverbots der Mutter liegt, ist nicht zu gewähren, auch wenn er kürzer als vier Wochen ist.

## Rechtsprechung

Abfragen (RIS, 27. 12. 2026, Rechtssätze der Justiz): ‚Stmk GVBG §30‘, ‚§30a‘, ‚§30b‘, ‚§30c‘, ‚§31a‘: keine Treffer.

## Nicht modelliert

@nicht-modelliert 20001642/p30/abs1: Gewährung aus besonderem Anlass steht im Ermessen.
@nicht-modelliert 20001642/p30/abs3: Volle Bezüge während des Sonderurlaubs, ohne Voraussetzung oder Rechnung.
* § 30b Abs 3 Satz 4: Im Schicht-, Wechsel- oder unregelmäßigen Dienst ist die Pflegefreistellung in vollen Stunden zu
  verbrauchen; die Stunden werden hier ohne Rücksicht auf die Dienstform gerechnet.
* Aus § 31a Abs 1 der Vorbehalt ‚ausgenommen Abs 2‘: Fälle der eingetragenen Partnerschaft oder gleichgeschlechtlichen
  Lebensgemeinschaft nach Abs 2 sind bei `fruehkarenz` nicht einzugeben (dafür `fruehkarenzPartnerschaft`).

@nicht-modelliert 20001642/p30b/abs7: Eine Urlaubsunterbrechung zählt zum Verbrauch, der hier Eingabe ist.
@nicht-modelliert 20001642/p30b/abs10: Verweis auf die Behandlung der Karenz nach dem St. MSchKG.
@nicht-modelliert 20001642/p30b/abs11: „Inanspruchnahme … durch eine Person für dasselbe Kind … nur einmal“ neben einem jährlichen
Stundenausmaß: Wortlaut ohne erkennbaren Anwendungsbereich, offen.
@nicht-modelliert 20001642/p30c/abs2: Glaubhaftmachung und Bescheinigung.
@nicht-modelliert 20001642/p30c/abs3: Entscheidungsfristen der Behörde in Arbeitstagen.
@nicht-modelliert 20001642/p30c/abs5: Kinder der eingetragenen Partnerin oder des Partners: Teil der Eingaben von `hospizAnlass`.
@nicht-modelliert 20001642/p30c/abs1/z1: Form der Maßnahme (Diensttausch, Einarbeitung), von der antragstellenden Person gewählt.
@nicht-modelliert 20001642/p30c/abs1/z2: Form der Maßnahme (Herabsetzung mit anteiliger Kürzung im beantragten Ausmaß).
@nicht-modelliert 20001642/p30c/abs1/z3: Form der Maßnahme (Freistellung gegen Entfall der Bezüge).
@nicht-modelliert 20001642/p30c/abs1/s1/satz4: Verweis auf die §§ 49 und 50 Stmk. L-DBR.
@nicht-modelliert 20001642/p30c/abs1/s1/satz5: Verweis auf die Fundstelle des Stmk. L-DBR.
@nicht-modelliert 20001642/p31a/abs5: Vorzeitiges Ende mit Aufhebung des gemeinsamen Haushalts, ohne weiteres Merkmal.
@nicht-modelliert 20001642/p31a/abs6: Verweis auf die Behandlung der Karenz nach dem St. MSchKG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 30a, 30b, 30c, 31a GVBG (Steiermark) | `stmk_pflegewoche_zweite_nur_nach_erster`, `stmk_fruehkarenz_nach_verbot`

namespace AustrianLawLean.StmkGVBG.Freistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Sonderurlaub (§ 30) -/

/-- § 30 Abs 2 mit Abs 4: Sonderurlaub zur Pflege eines behinderten Kindes. `tage` sind die begehrten Arbeitstage,
`bereits` die schon im Kalenderjahr gewährten. `nein`, wenn das Kind nicht im Haushalt lebt, keine erhöhte Familienbeihilfe
bezogen wird oder mehr als fünf Arbeitstage zusammenkommen; stehen zwingende dienstliche Erfordernisse entgegen, `offen`
(Lesart). `angemessen`: die dem Anlass angemessene Dauer ist nicht überschritten (Abs 4). `none` vor dem 1. März 2015.

@key 20001642/p30/abs2
@key 20001642/p30/abs4 -/
def sonderurlaubPflege (stichtag : Datum) (haushalt erhoehteFbh : Bool) (bereits tage : Nat)
    (zwingend angemessen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2015, 3, 1⟩ then none
  else if !haushalt || !erhoehteFbh || 5 < bereits + tage then some .nein
  else some (Wertung.und angemessen (match zwingend with
    | .nein => .ja
    | _ => .offen))

/-- Liegt `ende` mindestens drei Monate nach `beginn` (also „mehr als drei Monate“, wenn `ende` der letzte Tag ist)? Gibt es den
Monatstag drei Monate später nicht und ist `ende` das dafür eingesetzte Monatsende, ist es `offen`. -/
def mehrAlsDreiMonate (beginn ende : Datum) : Wertung :=
  let d := Datum.plusMonate beginn 3
  if d.tag < beginn.tag && ende = d then .offen else Wertung.ofBool (Datum.le d ende)

/-- § 30 Abs 5: Braucht die Gewährung die Zustimmung des Gemeinderates? Ja, wenn der Sonderurlaub ununterbrochen mehr als drei
Monate dauern soll (Ende nach dem Tag, der drei Monate nach dem Beginn liegt). `none` vor dem 1. März 2015.

@key 20001642/p30/abs5 -/
def sonderurlaubGemeinderat (beginn ende : Datum) : Option Wertung :=
  if Datum.lt beginn ⟨2015, 3, 1⟩ then none
  else some (mehrAlsDreiMonate beginn ende)

/-! ## Karenzurlaub (§ 30a) -/

/-- § 30a Abs 1 und 4: Kann ein Karenzurlaub gewährt werden? `nein` bei zwingenden dienstlichen Gründen oder wenn er länger als
drei Monate dauern soll und der Gemeinderat nicht zustimmt; `ja` heißt nur: die Gewährung ist zulässig (sie bleibt Ermessen).
`none` vor dem 20. August 2002.

@key 20001642/p30a/abs1
@key 20001642/p30a/abs4 -/
def karenzurlaubZulaessig (beginn ende : Datum) (zwingend : Wertung) (gemeinderatStimmtZu : Bool) : Option Wertung :=
  if Datum.lt beginn ⟨2002, 8, 20⟩ then none
  else some (Wertung.und (Wertung.nicht zwingend)
    (Wertung.oder (Wertung.ofBool gemeinderatStimmtZu) (Wertung.nicht (mehrAlsDreiMonate beginn ende))))

/-- § 30a Abs 5 Satz 2: Ab welchem Tag die Anrechnung wirkt: der Monatserste, der auf die Antragstellung folgt (auch bei einem
Antrag am Ersten der nächste Monatserste). `none` vor dem 20. August 2002.

@key 20001642/p30a/abs5 -/
def anrechnungWirksamAb (antrag : Datum) : Option Datum :=
  if Datum.lt antrag ⟨2002, 8, 20⟩ then none
  else some (if antrag.monat = 12 then ⟨antrag.jahr + 1, 1, 1⟩ else ⟨antrag.jahr, antrag.monat + 1, 1⟩)

/-- § 30a Abs 5 Satz 1: Für die Vorrückung angerechnete halbe Tage von `karenztage` Kalendertagen sonstigen Karenzurlaubs:
mit Antrag die Hälfte (also `karenztage` halbe Tage), ohne Antrag nichts. `none` vor dem 20. August 2002.

@key 20001642/p30a/abs5/satz1 -/
def vorrueckungHalbeTage (stichtag : Datum) (antrag : Bool) (karenztage : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 8, 20⟩ then none else some (if antrag then karenztage else 0)

/-! ## Pflegefreistellung (§ 30b) -/

/-- Ab wann die Fassung des § 30b gilt. -/
def seit2023 : Datum := ⟨2023, 6, 16⟩

/-- § 30b Abs 1: Der Grund der Verhinderung. -/
inductive Grund where
  /-- Z 1: Pflege eines erkrankten oder verunglückten nahen Angehörigen oder Kindes der Lebensgefährtin oder des Lebensgefährten. -/
  | pflegeAngehoerige
  /-- Z 2: Pflege einer sonstigen erkrankten oder verunglückten Person. -/
  | pflegeSonstige
  /-- Z 3: Betreuung des Kindes, weil die Betreuungsperson ausfällt. -/
  | betreuungsausfall
  /-- Z 4 lit a: Begleitung des Kindes beim stationären Aufenthalt. -/
  | begleitung
  /-- Z 4 lit b: Begleitung des behinderten Kindes mit erhöhter Familienbeihilfe. -/
  | begleitungBehindert
  deriving DecidableEq, Repr

/-- Sachverhalt zum Antrag auf Pflegefreistellung. -/
structure Fall where
  /-- Grund nach Abs 1. -/
  grund : Grund
  /-- Die Person lebt im gemeinsamen Haushalt. -/
  haushalt : Bool
  /-- Eigenes Kind, Wahl- oder Pflegekind (Abs 8). -/
  eigenesKind : Bool
  /-- Erkrankter Elternteil, Ehepartnerin oder Ehepartner, eingetragene Partnerin oder eingetragener Partner (Abs 8a). -/
  elternOderPartner : Bool
  /-- Die Person ist naher Angehöriger im Sinn des Abs 2 oder Kind der Person in Lebensgemeinschaft. -/
  naherAngehoeriger : Bool
  /-- Alter der gepflegten Person in vollendeten Jahren. -/
  alter : Nat
  /-- Die gepflegte Person ist erkrankt, nicht bloß verunglückt (Abs 8 und 8a nennen nur die Erkrankung). -/
  krank : Bool
  /-- Eigenes Kind, Wahl-, Pflege-, Stiefkind, Kind der Person in Lebensgemeinschaft oder (Abs 9) der eingetragenen Partnerin
  oder des Partners: der Kreis des Abs 1 Z 3 und 4. -/
  kindImSinnDerZ3 : Bool
  /-- Die Pflege oder Betreuung ist notwendig; für Z 3 samt dem Ausfall der Betreuungsperson aus den dort genannten Gründen. -/
  notwendig : Wertung

/-- Erster Tag, an dem Abs 2 die Altersgrenze auch auf Abs 1 Z 3 bezieht (LGBl. Nr. 126/2026). -/
def kinderZ3Ab : Datum := ⟨2026, 12, 31⟩

/-- § 30b Abs 1, 2, 8 und 8a: Ob der Grund eine Pflegefreistellung trägt (noch ohne Höchstausmaß). Fehlt der gemeinsame
Haushalt, trägt nur die Pflege eines eigenen erkrankten Kindes (Abs 8), eines Elternteils oder der Partnerin oder des Partners
(Abs 8a), bei einer bloß verunglückten Person ohne Haushalt `offen`; Z 2 verlangt den Haushalt, Z 3 nennt ihn nicht. Z 3 und 4
gelten nur für die dort genannten Kinder (`kindImSinnDerZ3`). Als Kind im Sinn des Abs 1 Z 1 gilt nur, wer unter 18 ist
(Abs 2), seit 31. Dezember 2026 auch im Sinn der
Z 3 (LGBl. Nr. 126/2026; davor nannte Abs 2 die Z 2, die keine Kinder nennt, und Z 3 blieb ohne Altersgrenze); ein erwachsenes
Kind ist als Verwandter in gerader Linie Angehöriger. Für Kinder der eingetragenen Partnerin oder
des eingetragenen Partners (Abs 9, im Rahmen der Abs 1 bis 6, also ohne Abs 8) wird `naherAngehoeriger` gesetzt, nicht
`eigenesKind`. `none` vor dem 16. Juni 2023.

@key 20001642/p30b/abs1
@key 20001642/p30b/abs2
@key 20001642/p30b/abs8
@key 20001642/p30b/abs8a
@key 20001642/p30b/abs9 -/
def grundTraegt (stichtag : Datum) (f : Fall) : Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else some (Wertung.und f.notwendig (match f.grund with
    | .pflegeAngehoerige =>
        if !f.naherAngehoeriger then .nein
        else if f.haushalt then .ja
        else if (f.eigenesKind && f.alter < 18) || f.elternOderPartner then (if f.krank then .ja else .offen)
        else .nein
    | .pflegeSonstige => Wertung.ofBool f.haushalt
    | .betreuungsausfall => Wertung.ofBool (f.kindImSinnDerZ3 && (Datum.lt stichtag kinderZ3Ab || f.alter < 18))
    | .begleitung => Wertung.ofBool (f.kindImSinnDerZ3 && f.alter < 10)
    | .begleitungBehindert => Wertung.ofBool f.kindImSinnDerZ3))

/-- § 30b Abs 4 Z 2 lit a: Hat das erkrankte Kind das zwölfte Lebensjahr „noch nicht überschritten“? Vor dem zwölften
Geburtstag `ja`, ab dem dreizehnten `nein`, dazwischen `offen` (siehe Lesarten).

@key 20001642/p30b/abs4 -/
def zwoelftesNichtUeberschritten (alterVollendet : Nat) : Wertung :=
  if alterVollendet < 12 then .ja
  else if alterVollendet < 13 then .offen
  else .nein

/-- § 30b Abs 3 und 4: Reicht der Anspruch noch für `begehrt` Stunden? Die erste Woche trägt jeden Grund des Abs 1; die zweite
nur nach Verbrauch der ersten und nur für den Grund des Abs 4 Z 2 (`zweiteWocheGrund`).

@key 20001642/p30b/abs3
@key 20001642/p30b/abs4 -/
def anspruchStunden (stichtag : Datum) (wochenstunden verbraucht begehrt : Nat) (zweiteWocheGrund : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else if verbraucht + begehrt ≤ wochenstunden then some .ja
  else if 2 * wochenstunden < verbraucht + begehrt then some .nein
  else some zweiteWocheGrund

/-- § 30b Abs 5: Bereits verbrauchte Stunden bei einer Änderung der Wochendienstzeit von `alt` auf `neu` Stunden, auf volle
Stunden aufgerundet. `none` ohne alte Wochendienstzeit und vor dem 16. Juni 2023.

@key 20001642/p30b/abs5 -/
def umgerechnet (stichtag : Datum) (alt neu verbraucht : Nat) : Option Nat :=
  if Datum.lt stichtag seit2023 || alt = 0 then none else some ((verbraucht * neu + (alt - 1)) / alt)

/-- § 30b Abs 4 Z 2 mit Abs 8: Trägt die Pflege die zweite Woche? Lit a: erkranktes Kind, das das zwölfte Lebensjahr noch nicht
überschritten hat; lit b: behindertes Kind mit erhöhter Familienbeihilfe, ohne Altersgrenze. Beides im gemeinsamen Haushalt;
für das eigene erkrankte Kind (Wahl- oder Pflegekind) entfällt der Haushalt (Abs 8). `none` vor dem 16. Juni 2023.

@key 20001642/p30b/abs4
@key 20001642/p30b/abs8 -/
def zweiteWocheGrund (stichtag : Datum) (krank behindertMitFbh haushalt eigenesKind : Bool) (alter : Nat)
    (notwendig : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else some (Wertung.und notwendig (
    if behindertMitFbh && (haushalt || (krank && eigenesKind)) then .ja
    else if krank && (haushalt || eigenesKind) then zwoelftesNichtUeberschritten alter
    else .nein))

/-- § 30b Abs 6: Darf bei erschöpfter Pflegefreistellung (zwei Wochenausmaße verbraucht) zu einem Zweck des Abs 4 noch offener
Erholungsurlaub ohne kalendermäßige Festlegung angetreten werden? `none` vor dem 16. Juni 2023.

@key 20001642/p30b/abs6 -/
def urlaubOhneFestlegung (stichtag : Datum) (wochenstunden verbraucht : Nat) (zweck : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else some (if verbraucht < 2 * wochenstunden then .nein else zweck)

/-! ## Rechte aus der Dienstzeit (§ 30a Abs 2, 3 und 6) -/

/-- § 30a Abs 2, 3 und 6: Zählt die Zeit des Karenzurlaubs für Rechte, die von der Dauer des Dienstverhältnisses abhängen? Ja
bei einer Karenz nach MSchG oder EKUG (Abs 6) oder soweit der Gemeinderat es zur Gänze verfügt (Abs 3), sonst nein (Abs 2).
`none` vor dem 20. August 2002.

@key 20001642/p30a/abs2
@key 20001642/p30a/abs3
@key 20001642/p30a/abs6 -/
def dienstzeitWirksam (stichtag : Datum) (mschgOderEkug gemeinderatVerfuegt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2002, 8, 20⟩ then none else some (mschgOderEkug || gemeinderatVerfuegt)

/-! ## Familienhospizfreistellung (§ 30c) -/

/-- § 30c Abs 1 und 4: Ist eine Maßnahme von `erste` Monaten mit Verlängerungen auf `gesamt` Monate zulässig?
`kind` ist die Betreuung eines schwerst erkrankten Kindes im Haushalt (Abs 4: 5 und 9 Monate), sonst Sterbebegleitung (3 und 6).
`none` vor dem 25. September 2010.

@key 20001642/p30c/abs1/satz1
@key 20001642/p30c/abs1/s1/satz6
@key 20001642/p30c/abs4/satz2 -/
def hospizDauerZulaessig (stichtag : Datum) (kind : Bool) (erste gesamt : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2010, 9, 25⟩ then none
  else some (decide (erste ≤ (if kind then 5 else 3) ∧ gesamt ≤ (if kind then 9 else 6) ∧ erste ≤ gesamt))

/-- § 30c Abs 1 und 4: Liegt ein Anlass für die Familienhospiz vor? Sterbebegleitung eines nahen Angehörigen oder von
Schwiegereltern, Schwiegerkindern, Wahl- und Pflegeeltern oder Kindern der Person in Lebensgemeinschaft (`erweiterterKreis`),
oder Betreuung eines im Haushalt lebenden schwerst erkrankten Kindes. `none` vor dem 25. September 2010.

@key 20001642/p30c/abs1/satz1
@key 20001642/p30c/abs1/s1/satz1
@key 20001642/p30c/abs1/s1/satz2
@key 20001642/p30c/abs4/satz1 -/
def hospizAnlass (stichtag : Datum) (sterbebegleitung naherAngehoeriger erweiterterKreis schwerstKrankesKindImHaushalt : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2010, 9, 25⟩ then none
  else some (Wertung.oder (Wertung.und sterbebegleitung (Wertung.oder naherAngehoeriger erweiterterKreis))
    schwerstKrankesKindImHaushalt)

/-- § 30c Abs 1 Schlussteil Satz 3: Eine Dienstplanerleichterung darf den Dienstbetrieb nicht erheblich beeinträchtigen.
`none` vor dem 25. September 2010.

@key 20001642/p30c/abs1/s1/satz3 -/
def dienstplanerleichterungZulaessig (stichtag : Datum) (erheblicheBeeintraechtigung : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2010, 9, 25⟩ then none else some (Wertung.nicht erheblicheBeeintraechtigung)

theorem stmk_hospiz_anlass :
    hospizAnlass ⟨2027, 1, 1⟩ .ja .ja .nein .nein = some .ja ∧
    hospizAnlass ⟨2027, 1, 1⟩ .ja .nein .ja .nein = some .ja ∧
    hospizAnlass ⟨2027, 1, 1⟩ .ja .nein .nein .nein = some .nein ∧
    hospizAnlass ⟨2027, 1, 1⟩ .nein .ja .ja .nein = some .nein ∧
    hospizAnlass ⟨2027, 1, 1⟩ .nein .nein .nein .ja = some .ja ∧
    hospizAnlass ⟨2010, 9, 24⟩ .ja .ja .ja .ja = none ∧
    dienstplanerleichterungZulaessig ⟨2027, 1, 1⟩ .ja = some .nein ∧
    dienstplanerleichterungZulaessig ⟨2027, 1, 1⟩ .nein = some .ja ∧
    dienstplanerleichterungZulaessig ⟨2010, 9, 24⟩ .nein = none := by decide +kernel

/-! ## Frühkarenzurlaub (§ 31a) -/

/-- § 31a Abs 1: Frühkarenzurlaub des Vaters oder zweiten Elternteils (außer in den Fällen des Abs 2) ab `beginn` für `tage`
Kalendertage. `lebensgemeinschaft`: Ehe, eingetragene Partnerschaft oder Lebensgemeinschaft mit der Mutter. `verbotsEnde` ist der
letzte Tag des Beschäftigungsverbots der Mutter. `geburt` ist der Tag der Geburt. Die dienstlichen Interessen sind eine
Wertung. `none` vor dem 16. Juni 2023.

@key 20001642/p31a/abs1
@key 20001642/p31a/abs7 -/
def fruehkarenz (geburt verbotsEnde beginn : Datum) (tage : Nat) (lebensgemeinschaft haushalt : Bool) (interessen : Wertung)
    (schonBeansprucht : Bool) : Option Wertung :=
  if Datum.lt beginn seit2023 then none
  else if schonBeansprucht || !lebensgemeinschaft || !haushalt || tage = 0 || 28 < tage || Datum.lt beginn geburt
      || Datum.lt verbotsEnde (Datum.plusTage beginn (tage - 1)) then some .nein
  else some (match interessen with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen)

/-- § 31a Abs 2: Frühkarenzurlaub in eingetragener Partnerschaft oder gleichgeschlechtlicher Lebensgemeinschaft: 28 bis 31
aufeinanderfolgende Tage zwischen Geburt und Vollendung des dritten Lebensmonats. `none` vor dem 16. Juni 2023.

@key 20001642/p31a/abs2 -/
def fruehkarenzPartnerschaft (geburt beginn : Datum) (tage : Nat) (haushalt schonBeansprucht : Bool) : Option Wertung :=
  if Datum.lt beginn seit2023 then none
  else
    let grenze := Datum.plusMonate geburt 3
    let letzter := Datum.plusTage beginn (tage - 1)
    some (Wertung.und (Wertung.ofBool (!schonBeansprucht && haushalt && decide (28 ≤ tage) && decide (tage ≤ 31)
        && Datum.le geburt beginn))
      (if grenze.tag < geburt.tag && letzter = grenze then .offen else Wertung.ofBool (Datum.lt letzter grenze)))

/-- § 31a Abs 3: Frühkarenzurlaub bei Annahme an Kindes statt oder unentgeltlicher Pflege: Kind unter zwei Jahren,
vier Wochen ab dem Tag der Übernahme. `none` vor dem 16. Juni 2023.

@key 20001642/p31a/abs3 -/
def fruehkarenzAdoption (geburt uebernahme beginn : Datum) (tage : Nat) (haushalt schonBeansprucht : Bool) :
    Option Bool :=
  if Datum.lt beginn seit2023 then none
  else some (!schonBeansprucht && haushalt && decide (tage = 28) && decide (beginn = uebernahme)
    && Datum.lt uebernahme (Datum.plusJahre geburt 2))

/-- § 31a Abs 4: Ist die Bekanntgabe am `tag` für die Geburt mit voraussichtlichem Termin `termin` rechtzeitig? Sei `d` der Tag
zwei Monate davor. Nach `d` `nein`. Bis zum letzten Werktag bis `d` `ja`. Gibt es den Monatstag nicht (`d` ist dann das
Monatsende), ist `d` selbst `offen`; ebenso die freien Tage zwischen dem letzten Werktag und `d`. Kalenderrechnung ohne
Geltungsbeginn; die Fassungen prüfen die aufrufenden Funktionen. -/
def bekanntgabeRechtzeitig (k : Fristende.Fristkalender) (termin tag : Datum) : Wertung :=
  let d := DatumZurueck.monateZurueck termin 2
  if Datum.lt d tag then .nein
  else if d.tag < termin.tag && tag = d then .offen
  else if tag.toTag ≤ Fristende.vorangehenderWerktag k d.toTag then .ja
  else .offen

/-- § 31a Abs 4: Bekanntgabe des Frühkarenzurlaubs zum voraussichtlichen Geburtstermin `termin`, `none` vor dem
16. Juni 2023.

@key 20001642/p31a/abs4 -/
def fruehkarenzBekanntgabe (k : Fristende.Fristkalender) (termin tag : Datum) : Option Wertung :=
  if Datum.lt tag seit2023 then none else some (bekanntgabeRechtzeitig k termin tag)

/-- § 31a Abs 4: Bei Annahme an Kindes statt oder Übernahme in unentgeltliche Pflege ist spätestens am Tag `ereignis` bekannt zu
geben. `none` vor dem 16. Juni 2023.

@key 20001642/p31a/abs4 -/
def bekanntgabeAnnahme (ereignis tag : Datum) : Option Bool :=
  if Datum.lt ereignis seit2023 then none else some (Datum.le tag ereignis)

theorem stmk_bekanntgabe_annahme :
    bekanntgabeAnnahme ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = some true ∧ bekanntgabeAnnahme ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ = some false ∧
    bekanntgabeAnnahme ⟨2023, 6, 15⟩ ⟨2023, 6, 1⟩ = none := by decide +kernel

/-! ## Grenzfälle und Sätze -/

/-- Beispiel: erkranktes eigenes Kind von 11 Jahren im gemeinsamen Haushalt, notwendige Pflege. -/
def beispielFall : Fall :=
  { grund := .pflegeAngehoerige, haushalt := true, eigenesKind := true, elternOderPartner := false,
    naherAngehoeriger := true, alter := 11, krank := true, kindImSinnDerZ3 := true, notwendig := .ja }

theorem stmk_sonderurlaub_grenze :
    sonderurlaubPflege ⟨2027, 1, 1⟩ true true 0 5 .nein .ja = some .ja ∧
    sonderurlaubPflege ⟨2027, 1, 1⟩ true true 0 6 .nein .ja = some .nein ∧
    sonderurlaubPflege ⟨2027, 1, 1⟩ true true 3 3 .nein .ja = some .nein ∧
    sonderurlaubPflege ⟨2027, 1, 1⟩ false true 0 1 .nein .ja = some .nein ∧
    sonderurlaubPflege ⟨2027, 1, 1⟩ true false 0 1 .nein .ja = some .nein ∧
    sonderurlaubPflege ⟨2027, 1, 1⟩ true true 0 1 .ja .ja = some .offen ∧
    sonderurlaubPflege ⟨2015, 2, 28⟩ true true 0 1 .nein .ja = none ∧
    sonderurlaubPflege ⟨2015, 3, 1⟩ true true 0 1 .nein .ja = some .ja ∧
    sonderurlaubGemeinderat ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    sonderurlaubGemeinderat ⟨2027, 11, 30⟩ ⟨2028, 2, 29⟩ = some .offen ∧
    sonderurlaubGemeinderat ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = some .ja := by decide +kernel

theorem stmk_karenzurlaub_grenze :
    karenzurlaubZulaessig ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ .nein false = some .ja ∧
    karenzurlaubZulaessig ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ .nein false = some .nein ∧
    karenzurlaubZulaessig ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ .nein true = some .ja ∧
    karenzurlaubZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ .ja true = some .nein ∧
    karenzurlaubZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ .offen true = some .offen ∧
    karenzurlaubZulaessig ⟨2002, 8, 19⟩ ⟨2002, 9, 1⟩ .nein true = none ∧
    anrechnungWirksamAb ⟨2027, 3, 15⟩ = some ⟨2027, 4, 1⟩ ∧
    anrechnungWirksamAb ⟨2027, 3, 1⟩ = some ⟨2027, 4, 1⟩ ∧
    anrechnungWirksamAb ⟨2027, 12, 31⟩ = some ⟨2028, 1, 1⟩ ∧
    anrechnungWirksamAb ⟨2002, 8, 19⟩ = none ∧
    vorrueckungHalbeTage ⟨2027, 1, 1⟩ true 101 = some 101 ∧
    vorrueckungHalbeTage ⟨2027, 1, 1⟩ false 101 = some 0 ∧
    vorrueckungHalbeTage ⟨2002, 8, 19⟩ true 101 = none := by decide +kernel

theorem stmk_pflegefreistellung_grund :
    grundTraegt ⟨2027, 1, 1⟩ beispielFall = some .ja ∧
    grundTraegt ⟨2023, 6, 15⟩ beispielFall = none ∧
    grundTraegt ⟨2023, 6, 16⟩ beispielFall = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with haushalt := false } = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with haushalt := false, eigenesKind := false } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with haushalt := false, alter := 18 } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with haushalt := false, eigenesKind := false, elternOderPartner := true, alter := 80 } = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with naherAngehoeriger := false } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with notwendig := .offen } = some .offen ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with haushalt := false, krank := false } = some .offen ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with krank := false } = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .betreuungsausfall, kindImSinnDerZ3 := false } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .begleitung, alter := 9, kindImSinnDerZ3 := false } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .begleitungBehindert, kindImSinnDerZ3 := false } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .pflegeSonstige, haushalt := false } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .pflegeSonstige, naherAngehoeriger := false } = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .betreuungsausfall, haushalt := false } = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .begleitung, alter := 9 } = some .ja ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .begleitung, alter := 10 } = some .nein ∧
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .begleitungBehindert, alter := 30 } = some .ja := by
  decide +kernel

/-- Beide Seiten (§ 30b Abs 2 und Abs 1 Z 3): Ein 17-jähriges Kind trägt die Betreuung am 1. Jänner 2027, ein 18-jähriges nur bis
30. Dezember 2026. -/
theorem stmk_betreuung_alter_grenze :
    grundTraegt ⟨2027, 1, 1⟩ { beispielFall with grund := .betreuungsausfall, alter := 17 } = some .ja ∧
    grundTraegt ⟨2026, 12, 31⟩ { beispielFall with grund := .betreuungsausfall, alter := 18 } = some .nein ∧
    grundTraegt ⟨2026, 12, 30⟩ { beispielFall with grund := .betreuungsausfall, alter := 18 } = some .ja := by
  decide +kernel

/-- Die zweite Woche nach Abs 4 kommt erst nach der ersten: Ohne Grund des Abs 4 Z 2 endet der Anspruch nach einer
Woche, mit ihm nach zwei. -/
theorem stmk_pflegewoche_zweite_nur_nach_erster :
    anspruchStunden ⟨2027, 1, 1⟩ 40 0 40 .nein = some .ja ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 40 1 .nein = some .nein ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 40 40 .ja = some .ja ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 40 41 .ja = some .nein ∧
    anspruchStunden ⟨2027, 1, 1⟩ 40 39 2 .offen = some .offen ∧
    anspruchStunden ⟨2023, 6, 15⟩ 40 0 1 .ja = none ∧
    zwoelftesNichtUeberschritten 11 = .ja ∧ zwoelftesNichtUeberschritten 12 = .offen ∧
    zwoelftesNichtUeberschritten 13 = .nein ∧
    umgerechnet ⟨2027, 1, 1⟩ 40 20 15 = some 8 ∧ umgerechnet ⟨2027, 1, 1⟩ 20 40 8 = some 16 ∧
    umgerechnet ⟨2027, 1, 1⟩ 0 40 8 = none ∧ umgerechnet ⟨2023, 6, 15⟩ 40 20 8 = none := by
  decide +kernel

/-- Für jede Wochendienstzeit, jeden Verbrauch und jeden Grund gilt: Mehr als zwei Wochenausmaße im Jahr gibt es nie. -/
theorem stmk_pflege_nie_mehr_als_zwei_wochen (tag : Datum) (w v b : Nat) (g : Wertung)
    (h : anspruchStunden tag w v b g = some .ja) : v + b ≤ 2 * w := by
  unfold anspruchStunden at h
  split at h
  · cases h
  · split at h
    · omega
    · split at h
      · cases h
      · omega

example : ∃ tag w v b g, anspruchStunden tag w v b g = some .ja ∧ w < v + b :=
  ⟨⟨2027, 1, 1⟩, 40, 40, 40, .ja, by decide +kernel, by decide⟩

theorem stmk_hospiz_grenze :
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 3 6 = some true ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 4 6 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ false 3 7 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ true 5 9 = some true ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ true 6 9 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ true 5 10 = some false ∧
    hospizDauerZulaessig ⟨2027, 1, 1⟩ true 4 3 = some false ∧
    hospizDauerZulaessig ⟨2010, 9, 24⟩ false 1 1 = none ∧
    hospizDauerZulaessig ⟨2010, 9, 25⟩ false 1 1 = some true := by decide +kernel

/-- Frühkarenz nach Abs 1 endet spätestens mit dem Beschäftigungsverbot der Mutter. -/
theorem stmk_fruehkarenz_nach_verbot :
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 30⟩ 28 true true .nein false = some .ja ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 31⟩ 28 true true .nein false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 2, 28⟩ 7 true true .nein false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 29 true true .nein false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 0 true true .nein false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 28 false true .nein false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 28 true false .nein false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 28 true true .ja false = some .nein ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 28 true true .offen false = some .offen ∧
    fruehkarenz ⟨2023, 5, 1⟩ ⟨2023, 6, 26⟩ ⟨2023, 6, 15⟩ 7 true true .nein false = none ∧
    fruehkarenz ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 3, 1⟩ 28 true true .nein true = some .nein ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ 28 true true = some .nein ∧
    fruehkarenzAdoption ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 28 true true = some false := by decide +kernel

theorem stmk_fruehkarenz_partnerschaft_und_adoption :
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 3, 10⟩ 31 true false = some .ja ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 3, 11⟩ 31 true false = some .nein ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ 27 true false = some .nein ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ 28 true false = some .ja ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ 32 true false = some .nein ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ 28 true false = some .nein ∧
    fruehkarenzPartnerschaft ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ 28 false false = some .nein ∧
    fruehkarenzPartnerschaft ⟨2023, 1, 1⟩ ⟨2023, 1, 1⟩ 28 true false = none ∧
    fruehkarenzPartnerschaft ⟨2027, 11, 30⟩ ⟨2028, 1, 30⟩ 31 true false = some .offen ∧
    fruehkarenzAdoption ⟨2025, 4, 2⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 28 true false = some true ∧
    fruehkarenzAdoption ⟨2025, 4, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 28 true false = some false ∧
    fruehkarenzAdoption ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ 28 true false = some false ∧
    fruehkarenzAdoption ⟨2026, 1, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 27 true false = some false ∧
    fruehkarenzAdoption ⟨2022, 1, 1⟩ ⟨2023, 6, 1⟩ ⟨2023, 6, 1⟩ 28 true false = none := by decide +kernel

/-- Termin 15. Juli 2027: zwei Monate davor ist Samstag, der 15. Mai 2027, ein Werktag im Sinn des § 903 Satz 3; der 15. Mai
ist noch `ja`, der 16. `nein`. -/
theorem stmk_fruehkarenz_bekanntgabe_grenze :
    bekanntgabeRechtzeitig (Fristende.argKalender) ⟨2027, 7, 15⟩ ⟨2027, 5, 15⟩ = .ja ∧
    bekanntgabeRechtzeitig (Fristende.argKalender) ⟨2027, 7, 15⟩ ⟨2027, 5, 16⟩ = .nein ∧
    bekanntgabeRechtzeitig (Fristende.argKalender) ⟨2027, 4, 30⟩ ⟨2027, 2, 27⟩ = .ja ∧
    bekanntgabeRechtzeitig (Fristende.argKalender) ⟨2027, 4, 30⟩ ⟨2027, 2, 28⟩ = .offen ∧
    bekanntgabeRechtzeitig (Fristende.argKalender) ⟨2027, 4, 30⟩ ⟨2027, 1, 4⟩ = .ja ∧
    bekanntgabeRechtzeitig (Fristende.argKalender) ⟨2027, 4, 30⟩ ⟨2027, 3, 1⟩ = .nein ∧
    fruehkarenzBekanntgabe Fristende.argKalender ⟨2027, 7, 15⟩ ⟨2027, 5, 15⟩ = some .ja ∧
    fruehkarenzBekanntgabe Fristende.argKalender ⟨2023, 7, 15⟩ ⟨2023, 5, 15⟩ = none := by decide +kernel

theorem stmk_zweite_woche_grund_und_urlaub :
    zweiteWocheGrund ⟨2027, 1, 1⟩ true false true false 11 .ja = some .ja ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ true false true false 12 .ja = some .offen ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ true false true false 13 .ja = some .nein ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ true false false true 7 .ja = some .ja ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ true false false false 7 .ja = some .nein ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ false true true false 30 .ja = some .ja ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ false true false true 30 .ja = some .nein ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ true true false true 30 .ja = some .ja ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ false false true true 3 .ja = some .nein ∧
    zweiteWocheGrund ⟨2023, 6, 15⟩ true false true true 3 .ja = none ∧
    zweiteWocheGrund ⟨2027, 1, 1⟩ true false true false 7 .offen = some .offen ∧
    urlaubOhneFestlegung ⟨2027, 1, 1⟩ 40 79 .ja = some .nein ∧
    urlaubOhneFestlegung ⟨2027, 1, 1⟩ 40 80 .ja = some .ja ∧
    urlaubOhneFestlegung ⟨2027, 1, 1⟩ 40 80 .offen = some .offen ∧
    urlaubOhneFestlegung ⟨2023, 6, 15⟩ 40 80 .ja = none ∧
    dienstzeitWirksam ⟨2027, 1, 1⟩ false false = some false ∧ dienstzeitWirksam ⟨2027, 1, 1⟩ true false = some true ∧
    dienstzeitWirksam ⟨2027, 1, 1⟩ false true = some true ∧ dienstzeitWirksam ⟨2002, 8, 19⟩ true true = none := by
  decide +kernel

end AustrianLawLean.StmkGVBG.Freistellung
