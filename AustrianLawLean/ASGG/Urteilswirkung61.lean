import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Arbeitsrechtssachen: Wirkung des ersten Urteils, Teilurteil, namentlich genannte Arbeitnehmer, Neuerungen (§§ 60 bis 63 ASGG)

Gewinnen Sie den Kündigungsstreit und legt der Arbeitgeber Berufung ein, ist das Urteil trotzdem schon verbindlich und vollstreckbar.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 60 (`NOR12011320`), § 61
(`NOR12015046`), § 62 (`NOR40030106`), § 63 (`NOR12011323`).

Stichtag: § 61 in der gelesenen Fassung ab 1. Jänner 1995, nach dem Tag des Urteils. Davor ist die Antwort offen (`none`).

Zitate:
* **§ 60 ASGG** (`NOR12011320`): „kann ein Teilurteil (§ 391 ZPO) über den Fortbestand des Arbeitsverhältnisses nur auf Antrag gefällt werden.“
* **§ 61 Abs 1 ASGG** (`NOR12015046`): „Die rechtzeitige Erhebung der Berufung gegen das erste Urteil des Gerichts erster Instanz hemmt nur den Eintritt der Rechtskraft, nicht jedoch den Eintritt der Verbindlichkeit der Feststellung, den der Rechtsgestaltungswirkung oder den der Vollstreckbarkeit“.
* **§ 61 Abs 2 ASGG** (`NOR12015046`): „Urteile nach Abs. 1 Z 1 oder 2 wirken unbeschadet eines allfälligen Rückzahlungsanspruchs.“
* **§ 61 Abs 4 ASGG** (`NOR12015046`): „dies beantragt wird und es die soziale Lage des Arbeitnehmers zuläßt“.
* **§ 62 Abs 3 ASGG** (`NOR40030106`): „wirken nicht zurück.“
* **§ 63 Abs 2 ASGG** (`NOR12011323`): „ist bis zum Schluß der mündlichen Berufungsverhandlung und auch für den Prozeßgegner zulässig, der durch eine qualifizierte Person vertreten war, dies jedoch nur in Ansehung des von der vorgebrachten Neuerung betroffenen Anspruchs.“
* **§ 63 Abs 1 ASGG** (`NOR12011323`): „sofern es sich um ein Vorbringen einer Partei handelt, die bisher in keiner Lage des Verfahrens durch eine qualifizierte Person vertreten war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §61" --gericht Justiz`, 27 Treffer; `"ASGG §63"`, 14 Treffer).

* **RS0085775** (`ECLI:AT:OGH0002:1989:RS0085775`; 1989-11-15): »Als rückständiges laufendes Arbeitsentgelt kann nur das Entgelt für diejenige Zeit verstanden werden, in der der Arbeitnehmer die vereinbarte Arbeit schon erbracht hat und daher einen Lohnanspruch unabhängig von der Frage der Berechtigung der ausgesprochenen Entlassung oder Kündigung hat. Die Kündigungsentschädigung und die Urlaubsabfindung fallen nicht unter diesen Begriff.«
  Entscheidung zu § 61 Abs 1 **Z 2** (3 Ob 86/89, bei Beendigung rückständiges Entgelt) in der Fassung vor 1995; zu Z 1 sagt sie nichts.
* **RS0010229** (`ECLI:AT:OGH0002:1991:RS0010229`; 2025-06-23): »Ein gemäß § 61 ASGG vorläufig gezahlter Betrag ist mit gesetzlichen Zinsen zurückzuerstatten.«
* **RS0085764** (`ECLI:AT:OGH0002:1991:RS0085764`; 2025-06-25): »Der Empfänger der aufgrund eines vorläufig vollstreckbaren Urteils gezahlten Geldleistung kann im Falle der (endgültigen) Abänderung dieses Urteils dem Rückforderungsanspruch des Leistenden nicht den Einwand gutgläubigen Verbrauchs entgegensetzen.«
* **RS0113094** (`ECLI:AT:OGH0002:1999:RS0113094`; 2025-07-17): »Der vorläufige Weiterbestand des Arbeitsverhältnisses aufgrund der gemäß § 61 Abs 1 Z 1 ASGG eintretenden Verbindlichkeitswirkung des der Kündigungsanfechtungsklage stattgebenden ersten Rechtsgestaltungsurteiles des Gerichtes erster Instanz vorläufig bis zur Beendigung des Verfahrens ermöglicht die Anwendbarkeit des § 1155 ABGB, der ein bestehendes Arbeitsverhältnis voraussetzt.«
* **RS0086028** (`ECLI:AT:OGH0002:1994:RS0086028`; 2008-08-20): »Für betriebsverfassungsrechtliche Ansprüche nach § 50 Abs 2 ASGG gilt mit Ausnahme der im § 63 Abs 1 ASGG genannten Rechtsstreitigkeiten das Neuerungsverbot uneingeschränkt, auch wenn die Partei nicht qualifiziert vertreten war.«
  Also gilt § 63 Abs 1 für Streitigkeiten nach § 50 Abs 1 und für solche über den Fortbestand des Arbeitsverhältnisses.
* **RS0114701** (`ECLI:AT:OGH0002:2001:RS0114701`; 2001-01-25): Einen neuen Anspruch kann die unvertretene Partei nur geltend machen, wenn er vor Schluss der Verhandlung erster Instanz entstanden ist.

## Befunde

* **Befund:** Die Berufung des Arbeitgebers schiebt die Zahlung nicht auf, wenn das Urteil den Fortbestand bejaht und das laufende Gehalt
  zuspricht; wird es später abgeändert, ist zurückzuzahlen (`asgg_entlassung_vollstreckbar`).
* **Befund:** Die Kündigungsentschädigung ist davon nicht erfasst (`asgg_entlassung_vollstreckbar`).

## Annahmen

* Die Kündigungsentschädigung fällt weder unter Z 1 noch unter Z 2 (Lesart des Wortlauts): Z 1 erfasst nur, was aus dem Fortbestand
  abgeleitet ist, die Kündigungsentschädigung setzt das Ende voraus; sie ist auch nicht „bei Beendigung“ rückständiges Entgelt (so zu Z 2
  der Vorfassung RS0085775).
* „Erstes Urteil“ und die rechtzeitige Berufung gibt die Aufruferin an; § 464 ZPO rechnet `ZPO/Notfristen464.lean`.
* Ohne das Gesetz sagt das Modul nichts über die Hemmung im gewöhnlichen Zivilprozess (`nichtGeregelt`).

## Nicht modelliert

* Fassungen vor dem 1. Jänner 1995 (§ 61): `offen`.
* Die Zustellung an die namentlich Genannten und die Aushänge im Betrieb; nur die früheste Abnahme ist berechnet.
* @nicht-modelliert 10000813/p61/abs5: Bescheinigung im Hemmungsverfahren: Verfahrensführung.
* @nicht-modelliert 10000813/p62/abs1a: Beitritt als Nebenintervenient: Verfahrensform.
* @nicht-modelliert 10000813/p62/abs2/satz1: Bekanntmachung im Betrieb: Handlung des Gerichts.
* @nicht-modelliert 10000813/p62/abs2/satz2: Ort des Anschlags.
* @nicht-modelliert 10000813/p63/abs2/satz2: Verhandlung über die Neuerungen: Verfahrensführung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60 bis 63 ASGG, OGH RS0085775, RS0010229, RS0086028 | `asgg_entlassung_vollstreckbar`, `asgg_hemmung_beantragt`, `asgg_neuerungen`, `asgg_neues_vorbringen`

namespace AustrianLawLean.ASGG.Urteilswirkung61

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-! ## § 60: Teilurteil -/

/-- § 60: In einer Streitigkeit über den Fortbestand mit anderen Ansprüchen ist ein Teilurteil über den Fortbestand nur auf Antrag
    möglich. Ohne andere Ansprüche regelt § 60 nichts.
    * @key 10000813/p60/t1 -/
def teilurteilFortbestandZulaessig (andereAnspruecheStrittig antrag : Bool) : Ausgang :=
  if !andereAnspruecheStrittig then .nichtGeregelt
  else if antrag then .besteht else .ausgeschlossen

/-! ## § 61: Wirkungen trotz Berufung -/

/-- Die Ansprüche, deren erstes Urteil die Berufung nicht hemmt (§ 61 Abs 1 Z 1 bis 5). -/
inductive Anspruch where
  /-- Z 1: Fortbestand des Arbeitsverhältnisses und daraus abgeleitetes rückständiges laufendes Entgelt. -/
  | fortbestandUndEntgelt
  /-- Z 2: bei Beendigung rückständiges laufendes Entgelt. -/
  | rueckstandBeiBeendigung
  /-- Z 3: Arbeitspapiere und herauszugebende Gegenstände. -/
  | arbeitspapiere
  /-- Z 4: Zurückstellung von Arbeitsmitteln. -/
  | arbeitsmittel
  /-- Z 5: Streitigkeiten nach § 50 Abs 2. -/
  | betriebsverfassung
  /-- Alles andere, etwa Kündigungsentschädigung (Lesart, siehe Annahmen). -/
  | anderer
  deriving DecidableEq, Repr

/-- § 61 Abs 1 und 7: Wirkt das erste Urteil trotz rechtzeitiger Berufung (verbindlich, gestaltend, vollstreckbar)? Nicht für besondere
    Feststellungsverfahren nach § 54 Abs 1 (Abs 3) und nicht für andere Ansprüche (dort sagt § 61 nichts). Bei Z 2 kann die
    Vollstreckbarkeit nach Abs 4 gehemmt werden (`vollstreckbarkeitGehemmt`); die Gleichgestellten nach § 51 Abs 2 und 3 sind erfasst (Abs 7).
    * @key 10000813/p61/abs1/satz1
    * @key 10000813/p61/abs1/z1
    * @key 10000813/p61/abs1/z2
    * @key 10000813/p61/abs1/z3
    * @key 10000813/p61/abs1/z4
    * @key 10000813/p61/abs1/z5
    * @key 10000813/p61/abs3
    * @key 10000813/p61/abs7 -/
def wirktTrotzBerufung (urteilstag : Datum) (a : Anspruch) (feststellungNach54Abs1 erstesUrteil rechtzeitigeBerufung : Bool) :
    Option Ausgang :=
  abStichtag ⟨1995, 1, 1⟩ urteilstag <|
    if feststellungNach54Abs1 || !erstesUrteil || !rechtzeitigeBerufung then .nichtGeregelt
    else match a with
      | .anderer => .nichtGeregelt
      | _ => .besteht

/-- § 61 Abs 4 und 6: Hat das Gericht die Vollstreckbarkeit zu hemmen? Nur bei Z 2: auf Antrag vor Schluss der Verhandlung, wenn es die
    soziale Lage zulässt (Z 1), oder wenn der Arbeitnehmer schriftlich oder zu Protokoll verzichtet hat (Z 2). Ob die soziale Lage es
    zulässt, ist eine Wertung; sie kann teilweise ausfallen.
    * @key 10000813/p61/abs4/satz1
    * @key 10000813/p61/abs4/z1
    * @key 10000813/p61/abs4/z2
    * @key 10000813/p61/abs6 -/
def vollstreckbarkeitGehemmt (a : Anspruch) (antragVorSchluss : Bool) (lageLaesstZu : Wertung) (verzichtSchriftlichOderProtokoll : Bool) : Wertung :=
  if a != .rueckstandBeiBeendigung then .nein
  else (if antragVorSchluss then lageLaesstZu else .nein).oder (Wertung.ofBool verzichtSchriftlichOderProtokoll)

/-- Wohin die Entscheidung über die Hemmung gehört (§ 61 Abs 6). -/
inductive Hemmungsausspruch where
  /-- In das Urteil. -/
  | imUrteil
  /-- Bei mündlicher Verkündung: darf der Ausfertigung vorbehalten werden. -/
  | darfAusfertigungVorbehalten
  /-- § 61 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 61 Abs 6: Wohin gehört die Entscheidung über die Hemmung, wenn bei Z 2 ein Antrag vor Schluss der Verhandlung oder ein Verzicht
    vorliegt?
    * @key 10000813/p61/abs6 -/
def hemmungsausspruchOrt (a : Anspruch) (antragVorSchlussOderVerzicht muendlichVerkuendet : Bool) : Hemmungsausspruch :=
  if a != .rueckstandBeiBeendigung || !antragVorSchlussOderVerzicht then .nichtGeregelt
  else if muendlichVerkuendet then .darfAusfertigungVorbehalten else .imUrteil

/-- § 61 Abs 6: Gibt es ein Rechtsmittel gegen die Entscheidung über die Hemmung der Vollstreckbarkeit? Nein.
    * @key 10000813/p61/abs6 -/
def rechtsmittelGegenHemmung (a : Anspruch) (ueberHemmungEntschieden : Bool) : Ausgang :=
  if a == .rueckstandBeiBeendigung && ueberHemmungEntschieden then .ausgeschlossen else .nichtGeregelt

/-- § 61 Abs 2: Wirkt das Urteil auch nach Aufhebung oder Abänderung bis zum Ende des Verfahrens weiter? Ja, außer die Parteien
    vereinbaren anderes oder die Hemmung ist verfügt. Bei Z 1 und 2 bleibt der Anspruch auf Rückzahlung.
    * @key 10000813/p61/abs2/satz1
    * @key 10000813/p61/abs2/satz2 -/
def wirktWeiter (andereVereinbarung hemmungVerfuegt : Bool) : Bool := !andereVereinbarung && !hemmungVerfuegt

/-- § 61 Abs 2 Satz 2: Wirkt das Urteil unbeschadet eines Rückzahlungsanspruchs, sodass nach Abänderung mit Zinsen zurückzuzahlen ist
    (RS0010229)? Für Geld nach Z 1 und 2.
    * @key 10000813/p61/abs2/satz2 -/
def rueckzahlungMoeglich : Anspruch → Bool
  | .fortbestandUndEntgelt | .rueckstandBeiBeendigung => true
  | _ => false

/-! ## § 62: namentlich bestimmte Arbeitnehmer -/

/-- § 62 Abs 1: Erstrecken sich Rechtskraft und Wirkungen nach § 61 auf den namentlich bestimmten Arbeitnehmer, der nicht Partei ist?
    Nur in Streitigkeiten nach § 50 Abs 2.
    * @key 10000813/p62/abs1 -/
def wirktAufNamentlichGenannte (streitNach50Abs2 namentlichBestimmt : Bool) : Ausgang :=
  if streitNach50Abs2 && namentlichBestimmt then .besteht else .nichtGeregelt

/-- § 62 Abs 3: Wirken Urteile nach § 50 Abs 2 zurück? Nein, ausgenommen solche über den Fortbestand des Arbeitsverhältnisses, für die
    § 62 nichts anordnet.
    * @key 10000813/p62/abs3 -/
def urteilWirktZurueck (streitNach50Abs2 fortbestand : Bool) : Ausgang :=
  if streitNach50Abs2 && !fortbestand then .ausgeschlossen else .nichtGeregelt

/-- § 62 Abs 2 Satz 3: Ab dem wievielten Tag darf der Aushang abgenommen werden? Frühestens am dreißigsten, bei längerer Frist des
    Gerichts erst an deren letztem Tag.
    * @key 10000813/p62/abs2/satz3 -/
def fruehesteAbnahmeTag (gerichtsFristTage : Option Nat) : Nat := max 30 (gerichtsFristTage.getD 30)

/-! ## § 63: Neuerungen in der Berufung -/

/-- § 63 Abs 1 und 3: Entfällt das Neuerungsverbot des § 482 ZPO? Für Streitigkeiten nach § 50 Abs 1 oder über den Fortbestand, wenn die
    Partei in keiner Lage des Verfahrens qualifiziert vertreten war, und nicht gegen ein Versäumungsurteil.
    * @key 10000813/p63/abs1
    * @key 10000813/p63/abs3 -/
def neuerungsverbotEntfaellt (streitNach50Abs1 fortbestand jemalsQualifiziertVertreten versaeumungsurteil : Bool) : Bool :=
  (streitNach50Abs1 || fortbestand) && !jemalsQualifiziertVertreten && !versaeumungsurteil

/-- § 63 Abs 2 Satz 1: Ist das nach Abs 1 zu beachtende neue Vorbringen zulässig? Bis zum Schluss der mündlichen Berufungsverhandlung,
    auch für den qualifiziert vertreten gewesenen Prozessgegner, für ihn aber nur zum betroffenen Anspruch. Nach dem Schluss und ohne
    Neuerung nach Abs 1 regelt der Satz nichts.
    * @key 10000813/p63/abs2/satz1 -/
def neuesVorbringenZulaessig (neuerungNachAbs1 vomVertretenenGegner zumBetroffenenAnspruch bisSchlussDerBerufungsverhandlung : Bool) : Ausgang :=
  if !neuerungNachAbs1 then .nichtGeregelt
  else if vomVertretenenGegner && !zumBetroffenenAnspruch then .ausgeschlossen
  else if bisSchlussDerBerufungsverhandlung then .besteht else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- **Satz (Kündigungsstreit):** Das erste Urteil über den Fortbestand und das laufende Entgelt wirkt trotz Berufung; die
    Kündigungsentschädigung ist nicht erfasst. -/
theorem asgg_entlassung_vollstreckbar :
    wirktTrotzBerufung ⟨2027, 1, 1⟩ .fortbestandUndEntgelt false true true = some .besteht ∧
    wirktTrotzBerufung ⟨2027, 1, 1⟩ .anderer false true true = some .nichtGeregelt ∧
    wirktTrotzBerufung ⟨2027, 1, 1⟩ .fortbestandUndEntgelt true true true = some .nichtGeregelt ∧
    rueckzahlungMoeglich .fortbestandUndEntgelt = true := by
  decide +kernel

/-- **Satz (Hemmung):** Nur beim Rückstand bei Beendigung; ein Antrag nach Schluss der Verhandlung hilft nicht. -/
theorem asgg_hemmung_beantragt :
    vollstreckbarkeitGehemmt .rueckstandBeiBeendigung true .ja false = .ja ∧
    vollstreckbarkeitGehemmt .rueckstandBeiBeendigung false .ja false = .nein ∧
    vollstreckbarkeitGehemmt .rueckstandBeiBeendigung false .nein true = .ja ∧
    vollstreckbarkeitGehemmt .fortbestandUndEntgelt true .ja true = .nein := by
  decide

/-- **Satz (Neuerungen):** Ohne qualifizierte Vertretung darf in der Berufung Neues kommen, nicht gegen ein Versäumungsurteil. -/
theorem asgg_neuerungen :
    neuerungsverbotEntfaellt true false false false = true ∧
    neuerungsverbotEntfaellt false true false false = true ∧
    neuerungsverbotEntfaellt true false true false = false ∧
    neuerungsverbotEntfaellt true false false true = false ∧
    neuerungsverbotEntfaellt false false false false = false := by
  decide

/-- **Satz (Tabellen):** jede Eingabe der §§ 60 bis 62 und der Weiterwirkung. -/
theorem asgg_tabellen61 :
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => teilurteilFortbestandZulaessig p.1 p.2) =
      [.besteht, .ausgeschlossen, .nichtGeregelt, .nichtGeregelt] ∧
    wirktTrotzBerufung ⟨1994, 12, 31⟩ .arbeitspapiere false true true = none ∧
    wirktTrotzBerufung ⟨1995, 1, 1⟩ .arbeitspapiere false true true = some .besteht ∧
    wirktTrotzBerufung ⟨2027, 1, 1⟩ .arbeitsmittel false false true = some .nichtGeregelt ∧
    wirktTrotzBerufung ⟨2027, 1, 1⟩ .betriebsverfassung false true false = some .nichtGeregelt ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => wirktWeiter p.1 p.2) = [false, false, false, true] ∧
    [Anspruch.fortbestandUndEntgelt, .rueckstandBeiBeendigung, .arbeitspapiere, .arbeitsmittel, .betriebsverfassung, .anderer].map
      rueckzahlungMoeglich = [true, true, false, false, false, false] ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => wirktAufNamentlichGenannte p.1 p.2) =
      [.besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt] ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => urteilWirktZurueck p.1 p.2) =
      [.nichtGeregelt, .ausgeschlossen, .nichtGeregelt, .nichtGeregelt] ∧
    [none, some 10, some 30, some 45].map fruehesteAbnahmeTag = [30, 30, 30, 45] := by
  decide +kernel

/-- **Satz (neues Vorbringen):** Bis zum Schluss der Berufungsverhandlung zulässig; der vertretene Gegner darf nur zum betroffenen
    Anspruch Neues bringen. -/
theorem asgg_neues_vorbringen :
    neuesVorbringenZulaessig true false false true = .besteht ∧
    neuesVorbringenZulaessig true true true true = .besteht ∧
    neuesVorbringenZulaessig true true false true = .ausgeschlossen ∧
    neuesVorbringenZulaessig true false true false = .nichtGeregelt ∧
    neuesVorbringenZulaessig true true true false = .nichtGeregelt ∧
    neuesVorbringenZulaessig false false true true = .nichtGeregelt := by
  decide

/-- **Satz (Ausspruch über die Hemmung):** im Urteil, bei mündlicher Verkündung auch erst in der Ausfertigung; kein Rechtsmittel. -/
theorem asgg_hemmungsausspruch :
    hemmungsausspruchOrt .rueckstandBeiBeendigung true false = .imUrteil ∧
    hemmungsausspruchOrt .rueckstandBeiBeendigung true true = .darfAusfertigungVorbehalten ∧
    hemmungsausspruchOrt .rueckstandBeiBeendigung false false = .nichtGeregelt ∧
    hemmungsausspruchOrt .fortbestandUndEntgelt true false = .nichtGeregelt ∧
    rechtsmittelGegenHemmung .rueckstandBeiBeendigung true = .ausgeschlossen ∧
    rechtsmittelGegenHemmung .rueckstandBeiBeendigung false = .nichtGeregelt ∧
    rechtsmittelGegenHemmung .arbeitspapiere true = .nichtGeregelt := by
  decide

end AustrianLawLean.ASGG.Urteilswirkung61
