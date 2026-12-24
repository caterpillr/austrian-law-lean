import AustrianLawLean.IO.AbschoepfungTreuhaender
import AustrianLawLean.IO.AnfechtungKrise
import AustrianLawLean.IO.Entlohnung
import AustrianLawLean.IO.Glaeubigerversammlung
import AustrianLawLean.IO.InsolvenzVerfahrensregeln
import AustrianLawLean.IO.Insolvenzdatei
import AustrianLawLean.IO.PrivatinsolvenzEinkommen
import AustrianLawLean.IO.PrivatinsolvenzKosten
import AustrianLawLean.IO.PrivatinsolvenzVerlauf
import AustrianLawLean.IO.Restschuldbefreiung
import AustrianLawLean.IO.Sanierungsverfahren
import AustrianLawLean.IO.ZahlungsplanAenderung

/-!
# Welche Fassung der Insolvenzordnung gilt (§§ 270 bis 285 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 270 (`NOR40194585`), § 271 (`NOR40118022`), § 272 (`NOR40214129`), § 273 (`NOR40118062`), § 274 (`NOR40118063`), § 275 (`NOR40118064`), § 276 (`NOR40152097`), § 277 (`NOR40163907`), § 278 (`NOR40194075`), § 279 (`NOR40214130`), § 280 (`NOR40194077`), § 281 (`NOR40194078`), § 282 (`NOR40233199`), § 283 (`NOR40237003`), § 284 (`NOR40239158`), § 285 (`NOR40254171`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: das Abschöpfungsverfahren (§§ 199 bis 216) in `IO.Abschoepfung` und `IO.Restschuldbefreiung`, die Änderung eines Zahlungsplans (§ 198) in `IO.ZahlungsplanAenderung`, neue Finanzierungen (§§ 36a, 36b) in `IO.AnfechtungKrise`. Was eine Novelle an den einzelnen Bestimmungen geändert hat, steht in deren Modulen unter „Zeitlicher Bereich“.

* **Neue Regeln gelten meist nur für neue Fälle.** Welcher Tag zählt, ist je Bestimmung verschieden: der Tag der Eröffnung, der Tag eines Antrags oder der Tag einer Zahlung.
* **§ 273:** Die Reform von 2010, aus Konkurs- und Ausgleichsordnung wird die Insolvenzordnung.
* **§§ 278, 279:** Die Reform von 2017. Seit 1. November 2017 gibt es die Restschuldbefreiung ohne Mindestquote.
* **§ 280:** Wer damals schon in der Abschöpfung war, kann nach dem Ende der Abtretung oder fünf Jahre nach dem 1. November 2017 die Beendigung beantragen.
* **§ 281:** Wer damals einen Zahlungsplan abzahlte, kann auf das neue Recht umsteigen, solange der Plan läuft.
* **§§ 282 bis 285:** Die Änderungen von 2021 bis 2023, darunter die Entschuldung in drei Jahren. Für Verbraucher gibt es sie nur, wenn der Antrag vor dem 17. Juli 2026 da war (§ 283 Abs 9).

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 273 1/0, § 280 5/0, § 281 3/0, übrige 0/0; VwGH: § 275 8; VfGH je 0. Alle Rechtssätze der Justiz gelesen. Im Volltext gelesen: 8 Ob 12/18z, 8 Ob 20/18a, 8 Ob 31/18v, 8 Ob 99/18v, 8 Ob 50/19i, 3 Ob 63/19i, 8 Ob 67/22v, OLG Graz 3 R 20/18p.

* **OGH 1 Ob 157/13i, RS0129169** (2013): Verbotene Vertragsklauseln für den Insolvenzfall (§ 25b Abs 2) sind auch in alten Verträgen unwirksam, wenn das Verfahren nach dem 30. Juni 2010 eröffnet wurde.
* **OGH 8 Ob 12/18z, RS0132117** (2018): Der Weg über § 280 steht nur offen, wenn die Abtretung am 1. November 2017 oder später endete.
* **OGH 8 Ob 20/18a, RS0131932** (2018): Es zählt »die zuletzt geltende Abtretungserklärung«. Hat das Gericht die Abschöpfung nach altem Recht verlängert, ist ein früheres Ende nicht vorgesehen.
* **OGH 8 Ob 31/18v, RS0132015** (2018): Hat das Gericht die Entscheidung ausgesetzt und weitere Zahlungen aufgetragen, gilt § 280 nicht.
* **OGH 8 Ob 99/18v, RS0132296** (2018), **8 Ob 67/22v** (2022): Wer nach altem Recht genug gezahlt hat, wird weiterhin auch danach befreit. **8 Ob 67/22v** auch: Wie lange davor ein Zahlungsplan lief, wird auf die fünf Jahre des § 280 nicht angerechnet.
* **OGH 8 Ob 50/19i, RS0132740, RS0132741** (2019): Für den Umstieg nach § 281 muss sich nichts verschlechtert haben. Es geht aber nicht mehr, wenn Schulden schon wieder aufgelebt sind. Ist der Schuldner im Verzug und gemahnt, bleiben ihm 14 Tage.
* **OGH 3 Ob 63/19i, RS0132684** (2019): Beginnt nach dem Umstieg ein Abschöpfungsverfahren, fallen der alte Plan und die Befreiung daraus weg.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP zu § 281: Der Umstieg geht ‚über die Fälle des § 198 hinaus, der eine Änderung der Einkommens- und Vermögenslage erfordert.‘ ErläutRV 612 BlgNR XXIV. GP zu § 273: Die Reform von 2010 gilt grundsätzlich ‚nur auf neu eröffnete Insolvenzverfahren‘.

## Befunde

* **Ein Tag kann über die Regeln entscheiden** (`io_uebergang_stichtage`).
* **Die anderen Module rechnen mit denselben Tagen** (`io_uebergang_module`, `io_uebergang_weitere_module`): geprüft für alle Neuerungen dieser Liste außer dem Zahlungsplan von 2017, für den kein Modul eine eigene Grenze hat.
* **Alte Abschöpfungen konnten spätestens fünf Jahre nach der Reform enden** (`io_alte_abschoepfung`), außer das Gericht hatte sie verlängert oder ausgesetzt.
* **Umsteigen ohne Unglück** (`io_alter_zahlungsplan`): Anders als sonst muss sich beim Einkommen nichts geändert haben.

## Auslegung

* **Fünf Jahre seit dem 1. November 2017:** Sie sind im Modell mit dem 1. November 2022 voll; der Antrag geht ab dem Tag danach. Begann die Abtretung später, zählt ihr Beginn.
* **Wieder aufgenommene Verfahren:** Sie stehen dem neu eröffneten gleich; als Tag zählt dann die Wiederaufnahme.
* **`ausgeschlossen` bei einer alten Abschöpfung** heißt nur: nicht nach § 280. Das alte Recht kann trotzdem helfen (RS0132296).

## Spannungen

### Ist die alte Abschöpfung ganz abgelaufen, braucht es vielleicht keinen Antrag
**Art:** Einschränkung

**Wortlaut:** § 280 IO: „Nach Einleitung des Abschöpfungsverfahrens bis zur Entscheidung über die Restschuldbefreiung ist auf Antrag des Schuldners das Abschöpfungsverfahren zu beenden“ (`NOR40194077`).

**Rechtsprechung:** OLG Graz 3 R 20/18p, RG0000153, 6. März 2018, zu einer auf zehn Jahre verlängerten Abschöpfung: Die Befreiung ist »auch ohne Antrag zu erteilen, wenn der (verlängerte) Abschöpfungszeitraum abgelaufen ist«. Der OGH hat das, soweit gesehen, nicht entschieden.

**Modell:** `AlteAbschoepfung.beenden` antwortet nach dem Ende der Abtretung ohne Antrag `offen`, bei den fünf Jahren `ausgeschlossen` (`io_alte_abschoepfung`).

### Umstieg auf einen neuen Plan nur, solange nichts wieder aufgelebt ist
**Art:** Einschränkung

**Wortlaut:** § 281 IO: „Während der am 1. November 2017 noch nicht abgelaufenen Laufzeit des Zahlungsplans kann der Schuldner neuerlich die Abstimmung über einen Zahlungsplan und die Einleitung eines Abschöpfungsverfahrens beantragen.“ (`NOR40194078`)

**Rechtsprechung:** OGH 8 Ob 50/19i, RS0132741, 24. Mai 2019: Es »steht es entgegen, wenn Forderungen von Gläubigern bereits (teilweise) wieder aufgelebt sind«. Liegen »bei Antragstellung bereits Zahlungsverzug und Mahnung vor«, ist »die Antragsfrist des § 198 Abs 1 IO analog« einzuhalten.

**Modell:** `AlterPlan.umstieg` verlangt beides. Eine Mahnung, deren Rate am Tag des Antrags schon bezahlt ist, stört nicht (`io_alter_zahlungsplan`).

## Zeitlicher Bereich

* Das Modul rechnet selbst mit den Stichtagen. Verfahren vor 2010 rechnet `IO.KonkursordnungUebergang`; die Novellen in § 272 sind nicht erfasst.

## Nicht modelliert

* Wer das Gesetz vollzieht (§ 270), Verweise auf andere Gesetze (§ 271), ältere Novellen (§ 272), Weitergelten alter Anerkennungen (§ 274), Ersatz alter Begriffe (§ 275), einzelne Novellen der §§ 276 und 277.
* Anschlusskonkurse nach einem Ausgleich (§ 273 Abs 2), das alte Recht selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 270 bis 285 IO (Übergangsrecht 2010, 2017, 2021, alte Abschöpfungsverfahren und Zahlungspläne), OGH RS0129169, RS0132117, RS0131932, RS0132015, RS0132740, RS0132741, RS0132684, OLG Graz RG0000153 | `io_uebergang_stichtage`, `io_uebergang_module`, `io_uebergang_weitere_module`, `io_alte_abschoepfung`, `io_alter_zahlungsplan`, `io_alter_plan_nach_umstieg`

namespace AustrianLawLean.IO.InsolvenzUebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.ZahlungsplanAenderung (Ratenmahnung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Stichtage (§§ 273, 278, 279, 282 bis 285) -/

/-- Eine Neuerung. In Klammern steht, welcher Tag zählt. -/
inductive Neuerung where
  /-- Reform 2010 allgemein (Eröffnung oder Wiederaufnahme). Auch § 25b für ältere Verträge. -/
  | reform2010
  /-- §§ 69 bis 72d: Voraussetzungen der Eröffnung, 2010 (Antrag auf Eröffnung). -/
  | eroeffnung2010
  /-- § 31: Anfechtung wegen Kenntnis der Zahlungsunfähigkeit, 2010 (Tag des Geschäfts). -/
  | anfechtung2010
  /-- §§ 140 bis 165: Sanierungsplan, 2010 (Antrag auf den Plan). -/
  | sanierungsplan2010
  /-- §§ 92 bis 94, 147, 193 Abs 2: Mehrheiten, 2010 (Tagsatzung). -/
  | mehrheiten2010
  /-- Reform 2017 allgemein (Eröffnung oder Wiederaufnahme). -/
  | reform2017
  /-- §§ 63, 182, 258a: Zuständigkeit und Zustellung, 2017 (Antrag auf Eröffnung). -/
  | zustaendigkeit2017
  /-- §§ 82, 82a, 82c, 191: Lohn des Verwalters, 2017 (Antrag auf Entlohnung). -/
  | entlohnung2017
  /-- §§ 193, 194: Zahlungsplan, 2017 (Antrag auf den Plan). -/
  | zahlungsplan2017
  /-- §§ 199 bis 213: Abschöpfung in fünf Jahren, 2017 (Antrag auf Durchführung). -/
  | abschoepfung2017
  /-- §§ 183a bis 192b: Offenkundige Zahlungsunfähigkeit im Privatkonkurs, 2021 (Eröffnung). -/
  | privatkonkurs2021
  /-- §§ 36a, 36b: Schutz neuer Finanzierungen, 2021 (Tag des Geschäfts). -/
  | finanzierung2021
  /-- §§ 194, 197: Zahlungsplan, 2021 (Antrag auf den Plan). -/
  | zahlungsplan2021
  /-- § 198: Neuerliche Abstimmung, 2021 (Antrag darauf). -/
  | neueAbstimmung2021
  /-- §§ 199 bis 216: Tilgungsplan und Abschöpfungsplan, 2021 (Antrag auf Einleitung). -/
  | abschoepfung2021
  /-- § 204: Lohn des Treuhänders, 2021 (Tag der Arbeit). -/
  | treuhaenderlohn2021
  /-- § 258a: Gesellschaft ohne Vertreter, 2021 (Antrag auf Eröffnung). -/
  | gesellschaft2021
  /-- § 95a: Anmeldung durch einen Kurator, 2022 (Eröffnung oder Wiederaufnahme). -/
  | kurator2022
  /-- § 254 Abs 3a: Verhandlung per Video, 2023 (jeder Termin). -/
  | video2023
  deriving DecidableEq, Repr

/-- Erster Tag, an dem die Neuerung gilt. § 273 Abs 7 mit RS0129169: Beim Verbot von Vertragsklauseln kommt es auf den Tag des Vertrags nicht an.
    * @nicht-modelliert p270/t1: Vollziehung.
    * @nicht-modelliert p271/t1: Verweise auf andere Bundesgesetze.
    * @nicht-modelliert p272: Novellen vor 2010 und einzelne spätere.
    * @key p273/abs1
    * @nicht-modelliert p273/abs2: Anschlusskonkurse nach einem Ausgleich.
    * @key p273/abs3
    * @key p273/abs4
    * @key p273/abs5/satz1
    * @nicht-modelliert p273/abs5/satz2: Sperre bei Verfahren vor 2015, siehe `IO.SanierungsplanAntrag`.
    * @key p273/abs6/satz1
    * @nicht-modelliert p273/abs6/satz2: Anträge auf Nichtgewährung der Einsicht.
    * @key p273/abs7
    * @nicht-modelliert p273/abs8: Verfahrensregeln, die auch für Verfahren vor 2010 gelten.
    * @nicht-modelliert p274: Weitergelten alter Anerkennungen.
    * @nicht-modelliert p275: Ersatz alter Begriffe.
    * @nicht-modelliert p276/t1: Inkrafttreten des § 69 Abs 3a.
    * @nicht-modelliert p277/t1: Inkrafttreten des § 20 Abs 4.
    * @key p278/abs1
    * @key p278/abs2
    * @nicht-modelliert p278/abs3: § 63a, siehe `IO.Insolvenzgericht`.
    * @nicht-modelliert p278/abs4: Abweisung des Antrags.
    * @nicht-modelliert p278/abs5: Einstweiliger Verwalter.
    * @key p278/abs6
    * @nicht-modelliert p278/abs7: Vergütung der Gläubigerschutzverbände.
    * @nicht-modelliert p278/abs8: Unternehmensgruppen.
    * @nicht-modelliert p278/abs9: Ausländische Verfahren.
    * @key p279/abs2
    * @key p279/abs3
    * @nicht-modelliert p279/abs4: Stichtag des § 183 (Eröffnung, obwohl das Geld für die Kosten fehlt); in keinem Modul gerechnet.
    * @nicht-modelliert p282/abs1: Inkrafttreten.
    * @key p282/abs2
    * @nicht-modelliert p283/abs1: Inkrafttreten.
    * @nicht-modelliert p283/abs2: Stichtag für §§ 32, 57a, 187, 190 und 265; gerechnet in `IO.Anfechtungsgruende` und `IO.Insolvenzforderungen`.
    * @key p283/abs3
    * @key p283/abs4
    * @key p283/abs5
    * @key p283/abs6
    * @key p283/abs7
    * @key p283/abs8
    * @nicht-modelliert p283/abs9: Tilgungsplan für Verbraucher, siehe `IO.Abschoepfung`.
    * @key p284/t1 -/
def Neuerung.ersterTag : Neuerung → Datum
  | .reform2010 | .eroeffnung2010 | .anfechtung2010 | .sanierungsplan2010 | .mehrheiten2010 => ⟨2010, 7, 1⟩
  | .reform2017 => ⟨2017, 6, 26⟩
  | .zustaendigkeit2017 | .entlohnung2017 => ⟨2017, 7, 16⟩
  | .zahlungsplan2017 | .abschoepfung2017 => ⟨2017, 11, 1⟩
  | .privatkonkurs2021 => ⟨2021, 7, 1⟩
  | .finanzierung2021 | .zahlungsplan2021 | .neueAbstimmung2021 | .abschoepfung2021 => ⟨2021, 7, 17⟩
  | .gesellschaft2021 => ⟨2021, 8, 1⟩
  | .treuhaenderlohn2021 => ⟨2021, 8, 2⟩
  | .kurator2022 => ⟨2022, 7, 8⟩
  | .video2023 => ⟨2023, 7, 14⟩

/-- Gilt sie, wenn das Ereignis, auf das es ankommt, an diesem Tag war? -/
def Neuerung.gilt (n : Neuerung) (tag : Datum) : Bool := Datum.le n.ersterTag tag

/-- Privatkonkurs, eröffnet am 30. Juni 2021: noch altes Recht; am 1. Juli: neues. Der Antrag auf Abschöpfung vom 16. Juli 2021 fällt unter das Recht von 2017, der vom 17. Juli unter das von 2021. -/
theorem io_uebergang_stichtage :
    Neuerung.privatkonkurs2021.gilt ⟨2021, 6, 30⟩ = false ∧ Neuerung.privatkonkurs2021.gilt ⟨2021, 7, 1⟩ = true ∧ Neuerung.abschoepfung2021.gilt ⟨2021, 7, 16⟩ = false ∧ Neuerung.abschoepfung2017.gilt ⟨2021, 7, 16⟩ = true ∧ Neuerung.abschoepfung2021.gilt ⟨2021, 7, 17⟩ = true ∧
    [Neuerung.reform2010, .eroeffnung2010, .anfechtung2010, .sanierungsplan2010, .mehrheiten2010].map (·.gilt ⟨2010, 6, 30⟩) = [false, false, false, false, false] ∧ [Neuerung.reform2010, .eroeffnung2010, .anfechtung2010, .sanierungsplan2010, .mehrheiten2010].map (·.gilt ⟨2010, 7, 1⟩) = [true, true, true, true, true] ∧
    Neuerung.reform2017.gilt ⟨2017, 6, 25⟩ = false ∧ Neuerung.reform2017.gilt ⟨2017, 6, 26⟩ = true ∧ Neuerung.zustaendigkeit2017.gilt ⟨2017, 7, 15⟩ = false ∧ Neuerung.zustaendigkeit2017.gilt ⟨2017, 7, 16⟩ = true ∧ Neuerung.entlohnung2017.gilt ⟨2017, 7, 15⟩ = false ∧ Neuerung.entlohnung2017.gilt ⟨2017, 7, 16⟩ = true ∧
    Neuerung.gesellschaft2021.gilt ⟨2021, 7, 31⟩ = false ∧ Neuerung.gesellschaft2021.gilt ⟨2021, 8, 1⟩ = true ∧ Neuerung.treuhaenderlohn2021.gilt ⟨2021, 8, 1⟩ = false ∧ Neuerung.treuhaenderlohn2021.gilt ⟨2021, 8, 2⟩ = true ∧ Neuerung.kurator2022.gilt ⟨2022, 7, 7⟩ = false ∧ Neuerung.kurator2022.gilt ⟨2022, 7, 8⟩ = true ∧ Neuerung.video2023.gilt ⟨2023, 7, 13⟩ = false ∧ Neuerung.video2023.gilt ⟨2023, 7, 14⟩ = true := by
  decide

/-- Abschöpfung, Zahlungsplan, Mindestbetrag, Restschuldbefreiung und Schutz neuer Finanzierungen wechseln in ihren Modulen genau an diesen Tagen. -/
theorem io_uebergang_module :
    [(⟨2017, 10, 31⟩ : Datum), ⟨2017, 11, 1⟩, ⟨2021, 7, 16⟩, ⟨2021, 7, 17⟩].all (fun d =>
      Neuerung.abschoepfung2021.gilt d = (Abschoepfung.offenePlaene false d ≠ []) ∧
      Neuerung.abschoepfung2017.gilt d = (Abschoepfung.laufzeiten false d ≠ [7]) ∧
      Neuerung.abschoepfung2017.gilt d = ((⟨d, d.plusJahre 5, [], .keiner⟩ : Restschuldbefreiung.Lage).ergebnis d).isSome ∧
      Neuerung.zahlungsplan2021.gilt d = (⟨d, d, d⟩ : ZahlungsplanAenderung.Plan).neuesRecht ∧
      Neuerung.zahlungsplan2021.gilt d = (Schuldenregulierung.einkommensMonate d = 36) ∧
      Neuerung.neueAbstimmung2021.gilt d = (ZahlungsplanAenderung.anrechnung d 0 1 = 0) ∧
      Neuerung.finanzierung2021.gilt d = AnfechtungKrise.nachStichtag283 d) = true := by
  decide

/-- Dasselbe für die Stichtage von 2010, Juni und Juli 2017, 1. Juli und August 2021, 2022 und 2023: Eröffnung, Anfechtung, Sanierungsplan, Mehrheiten, Edikt, Zuständigkeit, Lohn, Privatkonkurs, Gesellschaft ohne Vertreter, Kurator und Video. -/
theorem io_uebergang_weitere_module :
    [(⟨2010, 6, 30⟩ : Datum), ⟨2010, 7, 1⟩, ⟨2017, 6, 25⟩, ⟨2017, 6, 26⟩, ⟨2017, 7, 15⟩, ⟨2017, 7, 16⟩, ⟨2021, 6, 30⟩, ⟨2021, 7, 1⟩, ⟨2021, 7, 31⟩, ⟨2021, 8, 1⟩, ⟨2021, 8, 2⟩, ⟨2022, 7, 7⟩, ⟨2022, 7, 8⟩, ⟨2023, 7, 13⟩, ⟨2023, 7, 14⟩].all (fun d =>
      Neuerung.reform2010.gilt d = Sanierungsverfahren.geltendesRecht d ∧
      Neuerung.eroeffnung2010.gilt d = (Eroeffnungsantrag.tagsatzungErstreckbar d true false).isSome ∧
      Neuerung.anfechtung2010.gilt d = (AnfechtungKrise.nachKriseneintritt d d (.am ⟨d.jahr - 1, 12, 31⟩) none = .ja) ∧
      Neuerung.sanierungsplan2010.gilt d = SanierungsplanAntrag.neuesRecht d ∧
      Neuerung.mehrheiten2010.gilt d = (Glaeubigerversammlung.angenommen d 2 1 0).isSome ∧
      Neuerung.reform2017.gilt d = (Bekanntmachung.fehlend d .natuerlichePerson none []).isSome ∧
      Neuerung.zustaendigkeit2017.gilt d = (Insolvenzgericht.massgeblicherTag d).isSome ∧
      Neuerung.zustaendigkeit2017.gilt d = (Insolvenzdatei.Gesellschaft.gmbh.zustellungAm d d).isSome ∧
      Neuerung.entlohnung2017.gilt d = Entlohnung.neueBetraege d ∧
      Neuerung.privatkonkurs2021.gilt d = (PrivatinsolvenzKosten.lage d true true .nein .nein PrivatinsolvenzKosten.vollstaendig .ausstaendig).offenkundigBekannt ∧
      Neuerung.privatkonkurs2021.gilt d = (PrivatinsolvenzEinkommen.ohneAntrag d .erhoehen).isSome ∧
      Neuerung.privatkonkurs2021.gilt d = (PrivatinsolvenzVerlauf.phase ⟨d, true, none, none⟩ d ≠ .keine) ∧
      Neuerung.gesellschaft2021.gilt d = ((⟨none, [], none⟩ : Insolvenzdatei.SpaetereZustellung).bewirktAm d).isSome ∧
      Neuerung.treuhaenderlohn2021.gilt d = (AbschoepfungTreuhaender.mindestImMonat d = 1500) ∧
      Neuerung.kurator2022.gilt d = (Forderungsanmeldung.kuratorStimme d true).isSome ∧
      Neuerung.video2023.gilt d = ({ InsolvenzVerfahrensregeln.pruefungstagsatzung with tag := d }.moeglich .schuldner).isSome) = true := by
  decide +kernel

/-! ## Alte Abschöpfungen (§ 280) -/

/-- Ein Abschöpfungsverfahren, das vor dem 1. November 2017 beantragt wurde und über das noch nicht entschieden ist. -/
structure AlteAbschoepfung where
  /-- Beginn der Abtretung. -/
  beginn : Datum
  /-- Letzter Tag der Abtretung, mit einer Verlängerung. -/
  ende : Datum
  /-- Das Gericht hat sie nach altem Recht verlängert. -/
  verlaengert : Bool
  /-- Das Gericht hat die Entscheidung ausgesetzt und weitere Zahlungen aufgetragen. -/
  ausgesetzt : Bool
  deriving DecidableEq, Repr

/-- § 280 mit RS0132117, RS0131932, RS0132015 und OLG Graz 3 R 20/18p: Ist das Verfahren nach § 280 am Tag `tag` zu beenden? `antrag`: Der Schuldner hat es beantragt.
    * @key p280/t1/satz1
    * @nicht-modelliert p280/t1/satz2: Ausspruch der Befreiung nach dem alten § 213. -/
def AlteAbschoepfung.beenden (a : AlteAbschoepfung) (antrag : Bool) (tag : Datum) : Ausgang :=
  if a.ausgesetzt || Datum.lt a.ende ⟨2017, 11, 1⟩ then .ausgeschlossen
  else if Datum.lt a.ende tag then (if antrag then .besteht else .offen)
  else if antrag && !a.verlaengert && Datum.lt ((if Datum.lt a.beginn ⟨2017, 11, 1⟩ then ⟨2017, 11, 1⟩ else a.beginn : Datum).plusJahre 5) tag then .besteht
  else .ausgeschlossen

/-- Eine Abschöpfung von 1. Juni 2016 bis 1. Juni 2023 konnte ab 2. November 2022 enden. Wäre sie verlängert worden, erst nach dem neuen Ende. Eine, die am 31. Oktober 2017 abgelaufen war, fällt nicht unter § 280. -/
theorem io_alte_abschoepfung :
    let a : AlteAbschoepfung := ⟨⟨2016, 6, 1⟩, ⟨2023, 6, 1⟩, false, false⟩
    a.beenden true ⟨2022, 11, 1⟩ = .ausgeschlossen ∧ a.beenden true ⟨2022, 11, 2⟩ = .besteht ∧ a.beenden false ⟨2022, 11, 2⟩ = .ausgeschlossen ∧ a.beenden false ⟨2023, 6, 2⟩ = .offen ∧ a.beenden true ⟨2023, 6, 2⟩ = .besteht ∧ a.beenden false ⟨2023, 6, 1⟩ = .ausgeschlossen ∧
    ({ a with verlaengert := true }).beenden true ⟨2022, 11, 2⟩ = .ausgeschlossen ∧ ({ a with verlaengert := true }).beenden true ⟨2023, 6, 2⟩ = .besteht ∧ ({ a with ausgesetzt := true }).beenden true ⟨2023, 6, 2⟩ = .ausgeschlossen ∧
    ({ a with ende := ⟨2017, 10, 31⟩ }).beenden true ⟨2017, 12, 1⟩ = .ausgeschlossen ∧ ({ a with ende := ⟨2017, 11, 1⟩ }).beenden true ⟨2017, 12, 1⟩ = .besteht ∧
    ({ a with beginn := ⟨2017, 10, 31⟩ }).beenden true ⟨2022, 11, 1⟩ = .ausgeschlossen ∧ (⟨⟨2018, 1, 10⟩, ⟨2025, 1, 10⟩, false, false⟩ : AlteAbschoepfung).beenden true ⟨2023, 1, 10⟩ = .ausgeschlossen ∧ (⟨⟨2018, 1, 10⟩, ⟨2025, 1, 10⟩, false, false⟩ : AlteAbschoepfung).beenden true ⟨2023, 1, 11⟩ = .besteht := by
  decide

/-! ## Alte Zahlungspläne (§ 281) -/

/-- Laufzeit eines Zahlungsplans: vom ersten bis zum letzten Tag. -/
structure AlterPlan where
  /-- Erster Tag. -/
  beginn : Datum
  /-- Letzter Tag. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- § 281 mit 8 Ob 50/19i: Kann der Schuldner auf das neue Recht umsteigen? `aufgelebt`: Schulden sind schon wieder aufgelebt, auch nur zum Teil. `mahnungen`: alle Mahnungen bis zum Antrag, auch erledigte; es stören nur jene, deren Rate noch offen ist.
    * @key p281/t1/satz1
    * @nicht-modelliert p281/t1/satz2: Es gelten die Regeln von 2017. -/
def AlterPlan.umstieg (p : AlterPlan) (aufgelebt : Wertung) (mahnungen : List Ratenmahnung) (antrag : Datum) : Ausgang :=
  if Datum.lt ⟨2017, 11, 1⟩ p.beginn || Datum.lt antrag ⟨2017, 11, 1⟩ || Datum.lt p.ende antrag then .ausgeschlossen
  else befugnis (aufgelebt.nicht.und (.ofBool (mahnungen.all (·.hindertNicht antrag))))

/-- Ein Plan von 2016 bis 31. Mai 2023: Umstieg bis zum letzten Tag. Nach einer Mahnung vom Montag, 4. März 2019, bis 18. März, solange die Rate offen ist. Ist sie rechtzeitig nachgezahlt, geht es auch ein Jahr später. -/
theorem io_alter_zahlungsplan :
    let p : AlterPlan := ⟨⟨2016, 6, 1⟩, ⟨2023, 5, 31⟩⟩
    let m : List Ratenmahnung := [⟨⟨2019, 3, 4⟩, true⟩]
    p.umstieg .nein [] ⟨2023, 5, 31⟩ = .besteht ∧ p.umstieg .nein [] ⟨2023, 6, 1⟩ = .ausgeschlossen ∧ p.umstieg .nein [] ⟨2017, 11, 1⟩ = .besteht ∧ p.umstieg .nein [] ⟨2017, 10, 31⟩ = .ausgeschlossen ∧ p.umstieg .nein m ⟨2019, 3, 18⟩ = .besteht ∧ p.umstieg .nein m ⟨2019, 3, 19⟩ = .ausgeschlossen ∧ p.umstieg .nein [⟨⟨2019, 3, 4⟩, false⟩] ⟨2020, 3, 2⟩ = .besteht ∧ p.umstieg .ja [⟨⟨2019, 3, 4⟩, false⟩] ⟨2020, 3, 2⟩ = .ausgeschlossen ∧ p.umstieg .ja [] ⟨2019, 3, 18⟩ = .ausgeschlossen ∧ p.umstieg .offen [] ⟨2019, 3, 18⟩ = .offen ∧
    (⟨⟨2010, 11, 1⟩, ⟨2017, 11, 1⟩⟩ : AlterPlan).umstieg .nein [] ⟨2017, 11, 1⟩ = .besteht ∧ (⟨⟨2010, 10, 31⟩, ⟨2017, 10, 31⟩⟩ : AlterPlan).umstieg .nein [] ⟨2017, 11, 1⟩ = .ausgeschlossen ∧ (⟨⟨2017, 11, 2⟩, ⟨2024, 11, 1⟩⟩ : AlterPlan).umstieg .nein [] ⟨2018, 1, 8⟩ = .ausgeschlossen ∧ (⟨⟨2017, 11, 1⟩, ⟨2024, 11, 1⟩⟩ : AlterPlan).umstieg .nein [] ⟨2018, 1, 8⟩ = .besteht := by
  decide +kernel

/-- RS0132684: Gilt der alte Plan noch, mit der Befreiung daraus? `eingeleitet`: Das Gericht hat nach dem Umstieg das Abschöpfungsverfahren eingeleitet. `rechtskraeftig`: Dieser Beschluss ist rechtskräftig. -/
def alterPlanGilt (eingeleitet rechtskraeftig : Bool) : Ausgang := if !eingeleitet then .besteht else if rechtskraeftig then .ausgeschlossen else .offen

/-- Wer umsteigt, gibt den alten Plan auf: Bis zum Ende der Abschöpfung schuldet er wieder alles. -/
theorem io_alter_plan_nach_umstieg : alterPlanGilt false false = .besteht ∧ alterPlanGilt true true = .ausgeschlossen ∧ alterPlanGilt true false = .offen := by
  decide

end AustrianLawLean.IO.InsolvenzUebergang
