import AustrianLawLean.SbgWacheorganeG.Wacheorgane
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Berg- und Naturwachtverordnung: Bestellung, Organe, Ende der Funktion (§§ 3, 22, 23)

Keine Rechtsauskunft. Siehe README.

Fassung: Salzburger Berg- und Naturwachtverordnung, Gesetzesnummer `10000319`, RIS, geltende Fassung am 31. Dezember 2026:
§ 3 (`LSB40007999`, seit 16. September 2006), § 22 (`LSB12004233`, seit 1. September 1979), § 23 (`LSB40019898`, seit 1. September 2017;
Abs 2 neu gefasst durch LGBl. Nr. 75/2017; § 26 nennt für Abs 3 keine Änderung, Vorfassungen nicht gelesen).

Wortlaut (Auszug, Fassung vom 31. Dezember 2026):
* § 3 Abs 1 lit a: „die österreichische Staatsbürgerschaft besitzen oder auf die die Bestimmungen des § 2 Abs. 4 des Salzburger Landes-Wacheorganegesetzes anzuwenden sind,“
* § 3 Abs 1 lit c: „die für den Dienst in der Salzburger Berg- und Naturwacht erforderliche geistige, charakterliche und körperliche Eignung sowie Vertrauenswürdigkeit besitzen,“
* § 23 Abs 2: „Ein Naturschutzwacheorgan ist seines Amtes zu entheben, wenn eine zur Bestellung dieses Wacheorganes erforderliche Voraussetzung weggefallen ist oder das Naturschutzwacheorgan schwer oder wiederholt gegen seine Dienstobliegenheiten verstoßen hat. Ein solcher Verstoß liegt jedenfalls dann vor, wenn Schulungen wiederholt unentschuldigt nicht wahrgenommen werden.“
* § 22 Abs 1: „Nach Ablauf einer halben Stunde ist das jeweilige Organ jedenfalls beschlußfähig.“
* Salzburger Naturschutzgesetz 1999 § 56 Abs 2 (`LSB40023203`): „Die Bestellung und Vereidigung sowie die organisationsrechtliche Stellung der Naturschutzwacheorgane richtet sich sinngemäß nach den im Land für öffentliche Wacheorgane geltenden Rechtsvorschriften“.

## Rechtsprechung

Suche im RIS nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh; Abfrage des Lesers vom 30. Dezember 2026): kein Rechtssatz zu dieser Verordnung.

## Annahmen (Lesarten)

* Die Verordnung verweist für die Staatsbürgerschaft auf § 2 Abs 4 des Landes-Wacheorganegesetzes. Das Modell übernimmt diese Ausnahme als Eingabe `staatsbuergerOderAusnahme` und prüft sie nicht selbst.
* Nach § 56 Abs 2 Naturschutzgesetz gelten für die Bestellung sinngemäß die Regeln für öffentliche Wacheorgane. Das Modell wendet deshalb den Ausschluss des § 2 Abs 2 erster Satz Landes-Wacheorganegesetz an (`SbgWacheorganeG.ausschlussFestgestellt`) und die vorläufige Untersagung während eines Strafverfahrens nach dessen § 8 Abs 3. Gegenlesart: § 3 der Verordnung regelt die Voraussetzungen abschließend. Die übrige Vertrauenswürdigkeit bleibt die Wertung `eignung`.
* „Wiederholt“ in § 23 Abs 2 zweiter Satz heißt zweimal oder öfter. Der Text legt die Zahl nicht fest.
* Die Ausfälle zählt das Modell als Eingabe, und der Satz „jedenfalls dann“ macht sie zu einem hinreichenden Grund für den schweren oder wiederholten Verstoß.
* Die ordnungsgemäße Einberufung nach § 22 Abs 1 ist eine Tatsache-Eingabe, die vor der Beschlussfähigkeit steht. Der Lesart nach gilt die halbe Stunde nur für ordnungsgemäß einberufene Organe.
* Die Hälfte in § 22 Abs 1 ist „mindestens der Hälfte“ der stimmberechtigten Mitglieder (`2 · anwesend ≥ stimmberechtigt`), ungerade Zahlen aufgerundet nach dem Wortlaut.

## Geltungsbeginn

§ 3 gilt seit dem 16. September 2006, § 23 Abs 2 seit dem 1. September 2017. Vor diesen Tagen liefern `voraussetzungen` und `enthebungPflicht` `offen`, weil die Vorfassungen nicht gelesen sind. `untersagungMoeglich` und `beschlussfaehig` prüfen keinen Stichtag; für § 22 und § 23 Abs 3 ist im RIS-Index keine Änderung gelistet, gelesen wurden die Vorfassungen nicht.

## Nicht modelliert

* § 1: Errichtung der Berg- und Naturwacht als Organisation (Zweck, keine Rechtsfolge für Einzelne).
* § 2: die Aufgaben der Angehörigen (Aufklärung, Erziehung, Mitwirkung); Pflichten ohne Rechenschritt.
* @nicht-modelliert 10000319/p3/abs2: Ausbildung und Anmeldung (Verfahren).
* @nicht-modelliert 10000319/p3/abs3: amtsärztliche Untersuchung (Verfahren).
* @nicht-modelliert 10000319/p3/abs4: Strafregisterauskunft als Nachweis (Verfahren).
* § 4: Befragung und Sachverständige (Verfahren; die Kenntnisse sind als Wertung `kenntnisse` Eingabe).
* § 5: Bestellung und Vereidigung, Dienstausweis (Verfahren, Ausstattung).
* § 6: Kennzeichnung; Abs 3 (Schild „Einsatzleiter“ ab fünf beteiligten Organen) ist noch nicht modelliert.
* § 7: die bedingten Befugnisse des § 7 Abs 2 sind noch nicht modelliert.
* § 9: Weisungen und Verschwiegenheit.
* § 8: Ermächtigung besonders geschulter Organe durch die Bezirksverwaltungsbehörden, mit Prüfung nach § 8 Abs 2 (Befugnis der Behörde, kein Rechenschritt).
* § 10: Weiterbildung und Mindestdiensterfordernisse (Organisation).
* § 11: Dienstkleidung und Ausrüstung (Organisation).
* § 12: Versicherung und Entschädigung (Organisation; § 12 Abs 2 verweist auf das Reisegebührenrecht).
* § 13: Organe der Berg- und Naturwacht (Organisation).
* § 14: Landeskonferenz (Organisation; Zahlen und Amtsdauern noch nicht modelliert).
* § 15: Landesausschuss (Organisation; Zahlen und Amtsdauern noch nicht modelliert).
* § 16: Landesleiter (Organisation).
* § 17: Bezirkskonferenz (Organisation; Zahlen und Amtsdauern noch nicht modelliert).
* § 18: Bezirksausschuss (Organisation; Zahlen und Amtsdauern noch nicht modelliert).
* § 19: Bezirksleiter (Organisation; Zahlen und Amtsdauern noch nicht modelliert).
* § 20: Einsatzgruppe (Organisation).
* § 21: Einsatzgruppenleiter (Organisation; Zahlen und Amtsdauern noch nicht modelliert).
* @nicht-modelliert 10000319/p3/t1: Überschrift des § 3 (kein Rechtssatz).
* @nicht-modelliert 10000319/p22/t1: Überschrift des § 22 (kein Rechtssatz).
* @nicht-modelliert 10000319/p22/abs2: Beschlüsse mit einfacher Mehrheit und Stichentscheid des Vorsitzenden (Organisation, keine Frist).
* @nicht-modelliert 10000319/p23/abs1: Verzicht jederzeit möglich; der Zeitpunkt der Wirksamkeit steht nicht im Text.
* § 23 Abs 3: `untersagungMoeglich` prüft nur, ob die Befugnis besteht, nicht die Ermessensausübung.
* @nicht-modelliert 10000319/p23/abs4: Abgabe von Dienstausweis und Dienstabzeichen.
* @nicht-modelliert 10000319/p23/abs5: Enthebung von Funktionären nach Anhörung des Landesausschusses.
* § 24: Verwaltungsübertretung mit Geldstrafe bis 220 Euro (Dienstabzeichen, Dienstausweis, Meldepflicht, Verschwiegenheit). Die Strafnorm steht nicht als Funktion im Modell; sie gilt seit 1. Jänner 2002 (§ 26 Abs 3).
* § 25: Übergangsbestimmung für die Wahl der Organe innerhalb eines Jahres nach Inkrafttreten; durch Zeitablauf erledigt.
* § 26: Inkrafttreten und Fassungsdaten; das Modell rechnet mit den Stichtagen oben.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 22, 23 Sbg. Berg- und Naturwachtverordnung, § 56 Abs 2 Sbg. Naturschutzgesetz | `voraussetzungen`, `enthebungPflicht`, `beschlussfaehig`

namespace AustrianLawLean.SbgBergNaturwachtV

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgWacheorganeG (Verurteilung ausschlussFestgestellt musterVerurteilt)

/-- Fassung von § 3 (seit 16. September 2006). -/
def geltungsbeginnP3 : Datum := ⟨2006, 9, 16⟩

/-- Fassung von § 23 Abs 2 (seit 1. September 2017, LGBl. Nr. 75/2017). -/
def geltungsbeginnP23Abs2 : Datum := ⟨2017, 9, 1⟩

/-- Eine Bewerberin oder ein Bewerber nach § 3 Abs 1. Tatsachen sind Pflichtfelder; Wertungen haben die Voreinstellung `offen`. -/
structure Bewerber where
  /-- § 3 Abs 1 lit b: eigenberechtigt. -/
  eigenberechtigt : Bool
  /-- § 3 Abs 1 lit a: österreichische Staatsbürgerschaft oder Ausnahme nach § 2 Abs 4 des Landes-Wacheorganegesetzes. -/
  staatsbuergerOderAusnahme : Bool
  /-- Verurteilungen nach § 2 Abs 2 erster Satz Landes-Wacheorganegesetz (§ 56 Abs 2 Naturschutzgesetz). -/
  verurteilungen : List Verurteilung
  /-- § 3 Abs 1 lit c: geistige, charakterliche und körperliche Eignung sowie Vertrauenswürdigkeit. -/
  eignung : Wertung := offen
  /-- § 3 Abs 1 lit d: Kenntnisse nach der Befragung des § 4. -/
  kenntnisse : Wertung := offen
  /-- § 3 Abs 1 lit e: Kenntnis der Rechte und Pflichten. -/
  rechteUndPflichten : Wertung := offen

/-- § 3 Abs 1: Ist die Person als Naturschutzwacheorgan bestellbar? `nein`, wenn eine Tatsache fehlt; sonst die Verknüpfung der
    Wertungen. `ja` heißt nur, dass diesem Satz nichts entgegensteht. Vor dem 16. September 2006 liefert die Funktion `offen`.
    @key 10000319/p3/abs1 -/
def voraussetzungen (stichtag : Datum) (b : Bewerber) : Wertung :=
  if !Datum.le geltungsbeginnP3 stichtag then offen
  else if !b.eigenberechtigt || !b.staatsbuergerOderAusnahme || b.verurteilungen.any ausschlussFestgestellt then nein
  else AustrianLawLean.Grundlagen.Wertung.Wertung.und b.eignung
    (AustrianLawLean.Grundlagen.Wertung.Wertung.und b.kenntnisse b.rechteUndPflichten)

/-- § 22 Abs 1: Ist ein Organ beschlussfähig? Notwendig ist die ordnungsgemäße Einberufung (`einberufen`, Eingabe). Dann ist es
    nach Ablauf einer halben Stunde „jedenfalls“ beschlussfähig, sonst müssen mindestens die Hälfte der stimmberechtigten
    Mitglieder anwesend sein (`2 · anwesend ≥ stimmberechtigt`).
    @key 10000319/p22/abs1 -/
def beschlussfaehig (einberufen : Bool) (stimmberechtigt anwesend : Nat) (halbeStundeVorbei : Bool) : Bool :=
  einberufen && (halbeStundeVorbei || decide (stimmberechtigt ≤ 2 * anwesend))

/-- § 23 Abs 2 zweiter Satz: Schulungen „wiederholt unentschuldigt“ nicht wahrgenommen. Lesart: wiederholt heißt zweimal oder öfter. -/
def schulungsVerstoss (unentschuldigteAusfaelle : Nat) : Bool := decide (2 ≤ unentschuldigteAusfaelle)

/-- § 23 Abs 2: Ist ein Naturschutzwacheorgan seines Amtes zu entheben? Ist eine Voraussetzung weggefallen, muss es (`ja`); sonst
    entscheidet der schwere oder wiederholte Verstoß. Ein Verstoß liegt „jedenfalls“ vor, wenn Schulungen zweimal unentschuldigt
    ausfallen; sonst bleibt die Wertung `sonstVerstoss`. Vor dem 1. September 2017 liefert die Funktion `offen`.
    @key 10000319/p23/abs2 -/
def enthebungPflicht (stichtag : Datum) (weggefallen : Bool) (unentschuldigteAusfaelle : Nat) (sonstVerstoss : Wertung) : Wertung :=
  if !Datum.le geltungsbeginnP23Abs2 stichtag then offen
  else if weggefallen then ja
  else if schulungsVerstoss unentschuldigteAusfaelle then ja
  else sonstVerstoss

/-- § 23 Abs 3: Während eines Enthebungsverfahrens besteht die Befugnis zur vorläufigen Untersagung (`ja`; ob sie ausgeübt wird,
    ist Ermessen). Ohne ein solches Verfahren bleibt während eines Strafverfahrens nach § 2 Abs 2 Landes-Wacheorganegesetz der Weg
    über dessen § 8 Abs 3 (sinngemäß, § 56 Abs 2 Naturschutzgesetz), wenn die Untersagung notwendig ist. Sonst `nein`.
    @key 10000319/p23/abs3 -/
def untersagungMoeglich (enthebungsverfahren strafverfahren : Bool) (notwendig : Wertung) : Wertung :=
  if enthebungsverfahren then ja else if strafverfahren then notwendig else nein

/-! ## Beispiele und Sätze -/

/-- Muster: eine eigenberechtigte Staatsbürgerin, alle Wertungen offen. -/
def musterBewerber : Bewerber :=
  { eigenberechtigt := true, staatsbuergerOderAusnahme := true, verurteilungen := [] }

/-- Muster: alle Wertungen `ja`. -/
def musterBewerberJa : Bewerber :=
  { musterBewerber with eignung := ja, kenntnisse := ja, rechteUndPflichten := ja }

/-- **Beispiel (nicht leer, `nein`):** Ohne Staatsbürgerschaft und ohne Ausnahme nach dem Landes-Wacheorganegesetz ist die Person nicht bestellbar. -/
theorem bnw_beispiel_ohne_staatsbuergerschaft :
    voraussetzungen ⟨2026, 12, 31⟩ { musterBewerberJa with staatsbuergerOderAusnahme := false } = nein := by decide

/-- **Beispiel (nicht leer, `ja`):** Alle Wertungen `ja` und alle Tatsachen erfüllt. -/
theorem bnw_beispiel_ja :
    voraussetzungen ⟨2026, 12, 31⟩ musterBewerberJa = ja := by decide

/-- **Beispiel (`offen`):** Ohne Wertungen bleibt das Ergebnis offen. -/
theorem bnw_beispiel_offen :
    voraussetzungen ⟨2026, 12, 31⟩ musterBewerber = offen := by decide

/-- **Beispiel (Einberufung):** Ohne ordnungsgemäße Einberufung ist das Organ auch nach einer halben Stunde nicht beschlussfähig. -/
theorem bnw_nicht_einberufen : beschlussfaehig false 4 4 true = false := by decide

/-- **Beispiel (Grenze der Hälfte):** Von vier stimmberechtigten Mitgliedern sind zwei anwesend, das genügt (Gleichheit). -/
theorem bnw_halb_genuegt : beschlussfaehig true 4 2 false = true := by decide

/-- **Beispiel (Grenze der Hälfte):** Von vier stimmberechtigten Mitgliedern ist eines anwesend, das genügt nicht. -/
theorem bnw_eins_von_vier_nicht : beschlussfaehig true 4 1 false = false := by decide

/-- **Beispiel (halbe Stunde):** Nach Ablauf der halben Stunde ist das Organ auch ohne Anwesende beschlussfähig. Der Wortlaut sagt das
    ausdrücklich; ob das gewollt ist, sagt er nicht (Befund, kein Rechtssatz). -/
theorem bnw_halbe_stunde_ohne_anwesende : beschlussfaehig true 4 0 true = true := by decide

/-- **Satz (zwei Ausfälle genügen):** Sind zwei Schulungen unentschuldigt nicht wahrgenommen, liegt nach dem Wortlaut „jedenfalls“ ein
    solcher Verstoß vor; dann ist die Enthebung zu verfügen (für Stichtage ab dem 1. September 2017). -/
theorem bnw_zwei_ausfaelle_enthebung (d : Datum) (hd : Datum.le geltungsbeginnP23Abs2 d = true) :
    enthebungPflicht d false 2 nein = ja := by
  unfold enthebungPflicht
  simp [hd, schulungsVerstoss]

/-- **Beispiel (Grenze):** Ein unentschuldigter Ausfall allein genügt nicht; die Wertung bleibt. -/
theorem bnw_ein_ausfall_offen :
    enthebungPflicht ⟨2026, 12, 31⟩ false 1 offen = offen := by decide

/-- **Beispiel (Stichtag):** Vor dem 1. September 2017 liefert die Funktion `offen`, auch bei Wegfall einer Voraussetzung. -/
theorem bnw_vor_2017_offen :
    enthebungPflicht ⟨2017, 8, 31⟩ true 0 nein = offen := by decide

/-- **Beispiel (Untersagung):** Ohne Enthebungs- und Strafverfahren ist die vorläufige Untersagung `nein`; im
    Enthebungsverfahren besteht die Befugnis ohne weitere Voraussetzung. -/
theorem bnw_untersagung_ohne_verfahren :
    untersagungMoeglich false false ja = nein ∧ untersagungMoeglich true false nein = ja := by decide

/-- **Beispiel (Ausschluss):** Eine nicht getilgte Verurteilung mit zwölf Monaten Höchststrafe schließt aus, auch wenn alle
    Wertungen `ja` sind. -/
theorem bnw_beispiel_verurteilt :
    voraussetzungen ⟨2026, 12, 31⟩ { musterBewerberJa with verurteilungen := [musterVerurteilt] } = nein := by decide

end AustrianLawLean.SbgBergNaturwachtV
