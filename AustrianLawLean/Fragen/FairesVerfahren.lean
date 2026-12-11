import AustrianLawLean.EMRK.FairesVerfahren
import AustrianLawLean.EMRK.Doppelbestrafung
import AustrianLawLean.EMRK.Ausweisung
import AustrianLawLean.EMRK.Leben
import AustrianLawLean.EMRK.StrafeOhneGesetz
import AustrianLawLean.BVG.Beschwerde

/-!
# Fragen: faires Verfahren, Folterverbot, Doppelbestrafung, Todesstrafe, Strafe ohne Gesetz, Beschwerde an den VfGH

Beispielfragen an die Module von AP 193 (Lauf B): `EMRK/FairesVerfahren.lean`, `EMRK/Absolut.lean`, `EMRK/Ausweisung.lean`, `EMRK/Leben.lean`, `EMRK/Doppelbestrafung.lean`, `EMRK/StrafeOhneGesetz.lean`, `BVG/Beschwerde.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FairesVerfahren

open AustrianLawLean.EMRK

/-! ## Dauer des Verfahrens -/

/-- **Frage:** Wie lange darf ein Verfahren dauern, bis es gegen Art 6 EMRK verstößt?
    **Antwort:** Offen, eine feste Zahl gibt es nicht: Nach dem VfGH (G1743/2023) ist der Rechtsprechung des EGMR „keine fixe Obergrenze für die Angemessenheit der Verfahrensdauer, ab deren Überschreitung jedenfalls eine Verletzung des Art6 Abs1 EMRK anzunehmen wäre“, zu entnehmen. Die „angemessene Frist“ ist im Modell eine Wertung ohne Zahl: Solange sie offen ist, ist das Ergebnis `offen`, auch
    wenn alle anderen Garantien erfüllt sind (nie „fair“); steht fest, dass die Frist nicht angemessen war, ist Art 6 verletzt, gleich wie die übrigen ausfallen. Nicht die Dauer schlechthin zählt, sondern eine Verzögerung, die auf Versäumnisse staatlicher Organe zurückzuführen ist (VfGH B4/01). -/
theorem frage_verfahrensdauer :
    FairesVerfahren.pruefeVerfahren { FairesVerfahren.beispielAbs1 with angemesseneFrist := .offen } =
      .offen .angemesseneFrist ∧
    FairesVerfahren.pruefeVerfahren { FairesVerfahren.beispielAbs1 with angemesseneFrist := .nein } =
      .verletzt .angemesseneFrist ∧
    FairesVerfahren.pruefeVerfahren FairesVerfahren.beispielAbs1 = .gewahrt := by
  decide

/-! ## Zweimal bestraft -/

/-- **Frage:** Ich wurde vom Verwaltungsgericht rechtskräftig freigesprochen (das Verfahren wurde eingestellt). Darf die Behörde mich wegen derselben Tat noch einmal bestrafen?
    **Antwort:** Nein, wenn die Entscheidung endgültig war, es dieselbe Tat ist und beide Verfahren Strafverfahren desselben Staates sind: Art 4 des 7. ZP verbietet das (VfGH E3995/2024; Erkenntnisse der Verwaltungsgerichte sind endgültig, Revision und Beschwerde nach Art 144 B-VG zählen nicht als ordentliche Rechtsmittel, E2917/2020). Die Regel des
    § 30 Abs 1 VStG, „in der Regel auch dann“ zu verfolgen, ändert daran nichts. Offen ist es, solange „dieselbe Tat“ nicht feststeht; ausgenommen sind die Wiederaufnahme nach Abs 2 und komplementäre Verfahren (E1698/2017). -/
theorem frage_zweimal_bestraft :
    Doppelbestrafung.pruefeVerfolgung
      { erstes := .verwaltungsstraf, zweites := .verwaltungsstraf, endgueltig := .ja, dieselbeTat := .ja,
        selberStaat := .ja, wiederaufnahme := .nein, komplementaer := .nein } = .verboten ∧
    Doppelbestrafung.zweiteVerfolgungZulaessig .ja
      { erstes := .verwaltungsstraf, zweites := .verwaltungsstraf, endgueltig := .ja, dieselbeTat := .ja,
        selberStaat := .ja, wiederaufnahme := .nein, komplementaer := .nein } = .nein ∧
    Doppelbestrafung.pruefeVerfolgung
      { erstes := .verwaltungsstraf, zweites := .verwaltungsstraf, endgueltig := .ja, dieselbeTat := .offen,
        selberStaat := .ja } = .offen := by
  decide

/-! ## Abschiebung bei drohender Folter -/

/-- **Frage:** Darf ich in einen Staat abgeschoben werden, in dem mir Folter oder unmenschliche Behandlung droht?
    **Antwort:** Nein, wenn die Gefahr feststeht: Art 3 EMRK hat keinen Abs 2 und keine Abwägung, § 50 Abs 1 FPG erklärt die Abschiebung dann für unzulässig; es genügt eine reale Gefahr (VfGH E300/2022). Das öffentliche Interesse an der Abschiebung ist keine Prüfungsstufe. Offen ist es, solange die Gefahr nicht entschieden ist: Das Modell wertet das nie als „zulässig“, auch
    nicht, wenn sonst kein Sperrgrund besteht. -/
theorem frage_abschiebung_folter :
    Ausweisung.pruefeGefahr { folter := .ja } = .verboten ∧
    Ausweisung.unzulaessig50 { folter := .ja }
      { verletzungArt2Art3 := false, verfolgung := false, internSchutzalternative := false,
        egmrMassnahme := false, tatsaechlichUnmoeglich := false, identitaetVerschleiert := false,
        ladungNichtBefolgt := false, nichtMitgewirkt := false } = .ja ∧
    Ausweisung.unzulaessig50 {}
      { verletzungArt2Art3 := false, verfolgung := false, internSchutzalternative := false,
        egmrMassnahme := false, tatsaechlichUnmoeglich := false, identitaetVerschleiert := false,
        ladungNichtBefolgt := false, nichtMitgewirkt := false } = .offen := by
  decide

/-! ## Todesstrafe -/

/-- **Frage:** Darf Österreich im Krieg die Todesstrafe für Taten in Kriegszeiten vorsehen, wenn das 6. Zusatzprotokoll das erlaubt?
    **Antwort:** Nein: Das 6. ZP ließe es in Art 2 zu, Art 85 B-VG („Die Todesstrafe ist abgeschafft.“) und Art 1 des 13. ZP kennen keine Ausnahme für Kriegszeiten; nach dem VfGH (B711/94) garantiert die Bundesverfassung das Recht, nicht zur Todesstrafe verurteilt oder hingerichtet zu werden, „ausnahmslos“. Für Österreich ist die Antwort daher `nein`, gleich was Kriegszeit und
    Gesetz sagen. -/
theorem frage_todesstrafe_krieg :
    Leben.zp6Laesst .ja .ja = .ja ∧ Leben.oesterreichTodesstrafe .ja .ja = .nein := by
  decide

/-! ## Strafe ohne Gesetz, mildere Strafe -/

/-- **Frage:** Die Strafdrohung für meine Tat wurde nach der Tat gesenkt. Darf ich noch nach der höheren Strafdrohung bestraft werden?
    **Antwort:** Nein, wenn das neue Recht in seiner Gesamtauswirkung günstiger ist: Nach dem VfGH (G94/2017) gebietet Art 7 EMRK, bei Änderung der Rechtslage nach der Tat „die für den Angeklagten mildere Strafe zu verhängen“ (§ 61 StGB sagt es im Strafrecht ähnlich). Ist offen, ob das neue Recht günstiger ist, ist eine Strafe zwischen den beiden Drohungen `offen`; über der Drohung der
    Tatzeit verletzt sie Art 7 in jedem Fall (Abs 1 Satz 2). Im Beispiel: früher bis 24, jetzt bis 12 Monate. -/
theorem frage_mildere_strafe :
    StrafeOhneGesetz.pruefeHoehe
      { verhaengt := 13, drohungTatzeit := 24, drohungEntscheidung := some 12, neuesGuenstiger := .ja } =
      .ueberMilderes ∧
    StrafeOhneGesetz.pruefeHoehe { verhaengt := 13, drohungTatzeit := 24, drohungEntscheidung := some 12 } = .offen ∧
    StrafeOhneGesetz.pruefeHoehe { verhaengt := 25, drohungTatzeit := 24, drohungEntscheidung := some 12 } =
      .ueberTatzeitDrohung := by
  decide

/-! ## Beschwerde an den Verfassungsgerichtshof -/

/-- **Frage:** Ich bin mit dem Erkenntnis des Landesverwaltungsgerichts nicht einverstanden und meine, es verletze mich in einem Grundrecht. Kann ich es beim Verfassungsgerichtshof bekämpfen?
    **Antwort:** Ja, die Beschwerde nach Art 144 Abs 1 B-VG ist zulässig, wenn das Erkenntnis eines Verwaltungsgerichtes Gegenstand ist, ich die Verletzung in einem verfassungsgesetzlich gewährleisteten Recht behaupte und die Frist (sechs Wochen ab Zustellung, § 82 VfGG) gewahrt ist; ob sie Erfolg hat, ist `offen`, solange die Verletzung nicht feststeht, und der VfGH kann die Behandlung
    nach Abs 2 ablehnen (das ist keine Aussage, dass kein Recht verletzt wurde). Unzulässig ist sie, wenn das Erkenntnis nur die Zulässigkeit der Revision zum Inhalt hat (Abs 5). -/
theorem frage_beschwerde_vfgh :
    BVG.Beschwerde.pruefeBeschwerde144
      { gegenstandErkenntnis := .ja, behauptung := .ja, revisionszulaessigkeit := .nein, fristGewahrt := .ja } =
      .offen ∧
    BVG.Beschwerde.pruefeBeschwerde144
      { gegenstandErkenntnis := .ja, behauptung := .ja, revisionszulaessigkeit := .ja, fristGewahrt := .ja } =
      .unzulaessig .keineRevisionszulaessigkeit := by
  decide

end AustrianLawLean.Fragen.FairesVerfahren
