#!/usr/bin/env python3
"""Die Seite site/fristen.md gegen das Lean-Modul `Alltagsfristen/Uebersicht.lean` (Dauer, Beginn, freie Tage, Beispieldaten) und gegen die
hier festgehaltenen Texte und Belege: je Zeile Anlass, Folge, Paragraph, Dokumentnummern und Modulpfade, dazu Zahlen und Belege der Hinweise."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/fristen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Alltagsfristen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {
    "uebernahmeKind": "Übernahme des Kindes", "rueckwaertsBetriebsbeginn": "rückwärts vom Beginn des Betriebs",
    "endeArbeitsverhaeltnis": "Ende des Arbeitsverhältnisses", "endePflichtversicherung": "Ende Ihrer Pflichtversicherung", "endeAnspruchsberechtigung": "Ende Ihres Versicherungsschutzes", "beginnErstesArbeitsverhaeltnis": "Beginn des ersten beitragspflichtigen Arbeitsverhältnisses",
    "todAnwartschaft": "Tod der versicherten Person",
    "beginnPflichtversicherung": "Beginn Ihrer Pflichtversicherung", "verstaendigungBeitragsende": "Verständigung über das Ende der Beitragspflicht",
    "erstmaligerBeginn": "erstmaliger Beginn der Pflichtversicherung oder Berufsausübung",
    "verfuegbarkeitSelbstaendige": "Zeitpunkt, ab dem Sie verfügen können",
    "zustellung": "Zustellung", "zustellungOderVerkuendung": "Zustellung oder mündliche Verkündung", "ausfertigung": "Datum der Ausfertigung",
    "dienstantritt": "vereinbarter Dienstantritt oder letzter Tag der Frist dafür", "erstesAntreten": "erstes Antreten zur Prüfung", "belehrungVordienst": "Belehrung", "leistungOderAufwand": "erbrachte Leistung oder entstandener Aufwand", "ablehnungOderZwoelfMonate": "endgültige Ablehnung, ohne Entscheidung nach zwölf Monaten",
    "eintrittOderKenntnis": "Eintritt der Tatsache, bei nachgewiesener späterer Kenntnis diese",
    "rueckwaertsKarenzEndeMutter": "rückwärts vom Ende der Karenz der Mutter", "rueckwaertsKarenzOderTeilzeitEndeMutter": "rückwärts vom Ende der Karenz oder Teilzeit der Mutter", "inbetriebnahmeAnlage": "Inbetriebnahme", "zuerkennungZuschuss": "Zuerkennung",
    "erteilungGenehmigung": "Genehmigung der Räume, sonst Ende der letzten Betreuung",
    "kenntnisOderFreiheit": "Kenntnis, bei Behinderung deren Ende",
    "uebergabeMandat": "Übergabe oder Hinterlassen am Tatort", "bekanntgabe": "Bekanntgabe", "zustellungUrteil": "Zustellung des Urteils",
    "endeLeistungKasse": "Ende der Leistungspflicht der Krankenkasse",
    "wegfallHindernis": "Wegfall des Hindernisses", "kenntnisStoerung": "Kenntnis der Störung",
    "verkuendung": "Verkündung; waren Sie nicht dabei: Verständigung", "erhaltWare": "Erhalt der Ware",
    "erkennenUndBelehrung": "Sie erkennen es und wurden schriftlich belehrt", "vertragOderInfo": "Vertragsschluss, oder später die Unterlagen",
    "uebergabeSache": "Übergabe", "kuendigungstermin": "rückwärts vom Kündigungstermin", "mietzinsvereinbarung": "Mietzinsvereinbarung",
    "zusage": "Ihre Zusage, frühestens mit Kopie und Belehrung", "zugangKuendigung": "Zugang der Kündigung",
    "zugangBeendigung": "Zugang der Kündigung oder Entlassung", "kenntnisEintritt": "Kenntnis vom Eintritt des Schadens",
    "urlaubsjahrEnde": "Ende des Urlaubsjahres", "anspruchErhebbar": "Tag, an dem Sie klagen konnten",
    "behebungsfristBeginn": "Beginn der festgesetzten Behebungsfrist", "benuetzungsbewilligung": "Benützungsbewilligung oder Räumung durch den Vorbenützer",
    "erwerbWohnung": "Erwerb der ersten gemeinsamen Wohnung", "foerderansuchen": "Förderansuchen",
    "kenntnisTatsachen": "Kenntnis der maßgebenden Tatsachen", "teilzeitBeginn": "rückwärts vom gewünschten Beginn",
    "karenzEnde": "rückwärts vom Ende der Karenz",
    "todArbeitnehmer": "Tod des Arbeitnehmers", "pensionsantritt": "Antritt der Pension oder Bezugsbeginn des Sonderruhegelds (bei der Invaliditätspension: Zuerkennung)",
    "auszahlungMaerz": "Auszahlungstermin, der 15. März nach dem Winter", "rueckwaertsBezug": "rückwärts vom Beginn des Bezugs", "betriebsbewilligung": "Tag der Betriebsbewilligung",
    "rueckwaertsHalbjahresEnde": "rückwärts vom Ende dieses halben Jahres", "rueckwaertsGewollterBeginn": "rückwärts vom gewollten Beginn", "endeArbeitsunfaehigkeit": "Ende der Arbeitsunfähigkeit", "endeKrankenversicherung": "Ende der Versicherung oder Mitversicherung", "ausscheidenPension": "Ausscheiden aus der Pflichtversicherung", "beginnGeringfuegig": "Beginn der geringfügigen Beschäftigung", "ablaufBeitragsmonat": "Ende des Beitragsmonats", "ablaufBeitragszeitraum": "Ende des Zeitraums, für den der Beitrag gilt", "verstaendigungNachkauf": "schriftliche Verständigung über die Berechtigung", "vorschreibungBeitraege": "Vorschreibung der Beiträge", "beginnArbeitsunfaehigkeit": "Beginn der Arbeitsunfähigkeit", "ablaufGesamtverguetung": "Ende des Zeitraums, für den die Gesamtvergütung gezahlt wurde", "kenntnisScheidungsgrund": "Kenntnis des Scheidungsgrundes",
    "vertragsabschluss": "Vertragsabschluss", "kenntnisSchaden": "Kenntnis von Schaden und Schädiger",
    "kenntnisOderTod": "Kenntnis von Schaden und Schädiger; hatte der Getötete Ihnen Unterhalt zu leisten: sein Tod",
    "endeAnmeldemonat": "Ende des Anmeldemonats, in dem die Schutzdauer endet", "ersteVerwertung": "erste nicht nur vertrauliche Verwertung",
    "rechnung": "Tag, an dem eine Rechnung möglich war", "nichtgebrauch": "erste Möglichkeit, das Recht auszuüben",
    "rechtskraft": "Eintritt der Rechtskraft",
    "aufgebotsEdikt": "Edikt in der Ediktsdatei (bei Inhaberpapieren: erste Kundmachung im Anzeiger)",
    "aufforderungVerwahrnis": "Aufforderung des Gerichtsvorstehers",
    "erlag": "Tag der Hinterlegung bei Gericht",
    "starkstromBescheid": "Erlassung des Bescheids über die Entschädigung; beim Bundesgesetz laut OGH erst nach Ende des Enteignungsverfahrens",
    "aufforderungAbholen": "Zustellung der Aufforderung zum Abholen",
    "hinterlegungKennzeichen": "Hinterlegung der Kennzeichentafeln",
    "autoErstmalsHier": "Tag, an dem das Auto zum ersten Mal nach Österreich kam",
    "pickerlNichtBestanden": "Tag der Prüfung",
    "aufforderungPraemie": "Aufforderung zur Zahlung, frühestens ab Vertragsschluss",
    "zusendungSchreibenKasse": "Zusendung des Schreibens (ob Absenden oder Ankommen zählt, ist offen)",
    "mahnung": "Zugang der Mahnung",
    "ablehnung": "Zugang der begründeten Ablehnung",
    "faelligkeit": "Fälligkeit der Leistung",
    "anschlag": "Anschlag des Beschlusses im Haus", "kundmachungGemeindeamt": "Kundmachung beim Gemeindeamt",
    "mietende": "Ihre Kündigung oder die Einigung über das Mietende",
    "rueckstellung": "Rückgabe der Wohnung",
    "entbindung": "Geburt",
    "geburtstermin": "rückwärts vom errechneten Geburtstermin",
    "rechtskraftScheidung": "Rechtskraft der Scheidung",
    "anordnung": "Anordnung durch die Polizei",
    "beginnMassnahme": "Beginn der Maßnahme", "endeMassnahme": "Ende der Maßnahme",
    "antragsmonat": "rückwärts vom Beginn des Monats, in dem Sie den Antrag stellen",
    "bekanntwerden": "Tag, an dem Sie davon erfahren",
    "todBeamten": "Tod des Beamten",
    "voraussetzungErfuellt": "Tag, an dem die Voraussetzungen erfüllt sind",
    "jahresende": "Ende des Veranlagungsjahres", "geschaeftsjahrEnde": "Ende des Geschäftsjahrs",
    "anordnungNachschulung": "Anordnung der Nachschulung", "anordnungStufen": "Anordnung, die fehlenden Stufen zu machen", "erteilung": "Erteilung der Lenkberechtigung",
    "bestandeneTheorie": "bestandene Theorieprüfung", "letzteMotorradEinheit": "letzte Unterrichtseinheit aus der Ausbildung für A2 oder A", "aushaendigung": "Aushändigung", "abhandenkommen": "Abhandenkommen", "praktischePruefung": "praktische Fahrprüfung", "ablaufBefristung": "Ablauf der Befristung",
    "stichtag": "Stichtag der Wahl", "wahltag": "Wahltag", "rueckwaertsWahltag": "rückwärts vom Wahltag", "rueckwaertsPruefungstag": "rückwärts vom Prüfungstag",
    "ausfertigungGutachten": "Ausfertigung des Gutachtens", "ablaufBefundfrist": "Ablauf der Frist für die Untersuchung",
    "wohnsitzbegruendung": "Begründung des Wohnsitzes", "einreise": "Einreise", "behoerdlicheEntscheidung": "Entscheidung der Behörde",
    "zahlungBeitraege": "Zahlung der Beiträge", "faelligkeitBeitraege": "Fälligkeit der Beiträge (meist Monatsende; schreibt die Kasse sie vor, ab dem Ablauf des zweiten Werktags nach Aufgabe zur Post)", "ausscheiden": "Ausscheiden aus Bundesheer oder Heeresverwaltung", "ausscheidenFachverwendung": "Ausscheiden aus der Fachverwendung beim Verteidigungsministerium", "letztePruefung": "Letzte Prüfung", "ausscheidenSicherheitsvertrauensperson": "Ablauf der Funktionsperiode, Abberufung, Rücktritt, Ende des Arbeitsverhältnisses oder mehr als acht Wochen Verhinderung", "arbeitsunfall": "Unfall (das Gesetz nennt den Beginn nicht)", "letzteAuffrischung": "Kurs oder letzte Auffrischung", "verstaendigungProbe": "Verständigung, dass die Probe nicht entspricht", "bekanntgabeReservierung": "Bekanntgabe der Reservierung", "ersteZuweisungWunschkennzeichen": "Erste Zuweisung oder Bekanntgabe der Reservierung; danach je 15 Jahre", "erteilungBewilligung": "Erteilung der Bewilligung",
    "schriftlicherAntrag": "Schriftlicher Antrag", "kenntnisVomSchaden": "Kenntnis vom Schaden",
    "verstaendigungRueckuebereignung": "Verständigung vom Verfahren (Lesart, das Gesetz nennt den Beginn nicht)",
    "rueckuebereignungsAnlass": "Ablauf der Ausführungsfrist, Erlöschen der Baubewilligung oder Fertigstellung (10 Jahre: rechtskräftiger Ausspruch der Enteignung)",
    "letzteMessung": "Letzte Messung",
    "letzteUntersuchung": "Letzte Untersuchung", "letzteUnterweisung": "Letzte Unterweisung", "letzteUebung": "Letzte Übung", "letzteBegehung": "Letzte Begehung", "mitteilungArbeitsinspektorat": "Mitteilung des Arbeitsinspektorats", "beginnUnterbrechung": "Beginn der Unterbrechung",
    "widerrufZivildienst": "Widerruf", "eintrittZivildienstpflicht": "Eintritt der Zivildienstpflicht",
    "einlangenSperre": "Einlangen Ihrer Sperrerklärung bei der Behörde", "einlangenAnsuchen": "Einlangen Ihres Ansuchens",
    "einlangenSperreUnternehmen": "Beginn der Sperre (Lesart: Einlangen Ihrer Mitteilung beim Wettunternehmen)",
    "letzteKursbestaetigung": "letzte Bestätigung, sonst Bestellung", "fortbildungsfristBeginn": "Bestellung oder Ende der letzten Frist (im Gesetz nicht genannt)",
    "leistungOderAenderung": "Leistungserbringung oder Änderung",
    "zustellungMitteilung": "Zustellung der Mitteilung",
    "eintrittAenderung": "Eintritt der Änderung",
    "erlassungBescheid": "Erlassung des Steuerbescheids",
    "feststellungPv": "Feststellung der Pensionsversicherung",
    "ausstellungBestaetigung": "Ausstellung der Bestätigung",
    "ersterAntrag": "erster Antrag",
    "rueckwaertsAnspruchsende": "rückwärts vom Ende der beantragten Bezugsdauer",
    "bekanntwerdenVeraenderung": "Sie kennen die Veränderung",
    "wegfallRuhensgrund": "Wegfall des Ruhensgrunds",
    "todPflege": "Tod der gepflegten Person",
    "beginnPflegekarenz": "Beginn der Pflegekarenz oder Pflegeteilzeit",
    "unterkunftnahme": "Einzug",
    "aufgabeUnterkunft": "Auszug (auch bis zu drei Tage vorher)",
    "aenderungWohnsitz": "Änderung von Haupt- oder weiterem Wohnsitz",
    "mitteilungTitel": "Mitteilung, dass der Titel bewilligt ist",
    "kenntnisFalschbehandlung": "Sie erfahren von der falschen Behandlung",
    "kenntnisSachverhalt": "Sie kennen den Sachverhalt",
    "beginnAuslandsstudium": "Beginn des Auslandsstudiums",
    "eintrittEreignis": "Eintritt des Ereignisses",
    "erwerbSchenkung": "Erwerb",
    "rueckwaertsZivildienstEnde": "rückwärts vom Ende des Zivildienstes", "endeFreiwilligendienst": "Ende des Freiwilligendienstes",
    "endeErsatzleistung": "Ende der Ersatzleistung",
    "beginnZivildienst": "Beginn des Zivildienstes", "beginnFreiwilligesJahr": "Beginn des Freiwilligen Sozialjahres",
    "endeFreiwilligesJahr": "Ende des Freiwilligen Sozialjahres",
    "ablaufVerbuchungsjahr": "Ende des Jahres der Verbuchung",
    "uebergabeWohnstaette": "Übergabe",
    "kenntnisEreignis": "Sie erfahren von dem Ereignis",
    "koerperverletzung": "Verletzung oder Tod des Opfers",
    "ruhenWiederaufnahme": "Ruhen oder Wiederaufnahme",
    "ausscheidenGeschaeftsfuehrer": "Ausscheiden des Geschäftsführers", "verlangenBehoerde": "Verlangen der Behörde",
    "wegfallBefristetePension": "Ende der befristeten Pension",
    "todVersicherten": "Tod der versicherten Person", "erfuellungPensionsvoraussetzungen": "Erfüllung der Pensionsvoraussetzungen",
    "vollstaendigeAnzeigeCamping": "vollständige Anzeige", "novelle2022Camping": "Inkrafttreten am 1. Oktober 2022",
    "zustellungOderBekanntmachung": "Zustellung oder Bekanntmachung in der Insolvenzdatei",
    "zahlungsunfaehigkeit": "Eintritt der Zahlungsunfähigkeit",
    "mietvertragUntermiete": "Vereinbarung des Untermietzinses",
    "todMieter": "Tod des Hauptmieters",
    "zugangAnzeige": "Zugang der Anzeige des Mieters",
    "abrechnung": "Abrechnung",
    "rechnungslegung": "Rechnungslegung",
    "angebotBauvereinigung": "Angebot (den Beginn nennt der Absatz nicht)",
    "aufloesungOderKuendigung": "Auflösungsvereinbarung oder Zustellung Ihrer Kündigung",
    "ablehnungUebernahme": "Ablehnung durch den Erwerber (ohne Antwort: Ablauf Ihrer Nachfrist)",
    "ablehnungBewerbung": "Ablehnung der Bewerbung oder Beförderung",
    "kenntnisAblehnung": "Kenntnis von der Ablehnung der Bewerbung",
    "kenntnisKuendigung": "Kenntnis von der Kündigung",
    "kenntnisDiskriminierung": "Kenntnis von der Diskriminierung",
    "anforderung": "Erlass der Verordnung oder Rechtskraft der Entscheidung über die Anforderung",
    "einsatzende": "Ende des Einsatzes",
    "belaestigung": "Belästigung (Beginn nicht genannt)",
    "kenntnisAbstammung": "Kenntnis der Umstände, frühestens Geburt",
    "wirksamkeitBestimmung": "Wirksamkeit der Bestimmung",
    "kenntnisIrrtumZwang": "Sie erkennen Irrtum oder Täuschung, oder die Zwangslage endet",
    "rechtskraftAufloesung": "Rechtskraft der Auflösung",
    "empfangPolizze": "Erhalt des Versicherungsscheins",
    "ausscheidenGruppe": "Ausscheiden aus der Gruppe",
    "eintrittHaftungstatsachen": "Tatsachen, die Sie haftbar machen könnten",
    "vertragsende": "Vertragsende", "rueckwaertsPachtende": "rückwärts vom Ende der Pacht",
    "erfuellungGewaehrleistung": "Erfüllung Ihrer Gewährleistung",
    "einsatztagRettung": "Einsatztag (das Gesetz nennt keinen Beginn, dies ist eine Lesart)", "absendungKopie": "Absendung der Kopie des Beschlusses",
    "vorschreibung": "Tag der Vorschreibung",
}
FREI = {
    "auchHeiligabend": "nächster Werktag, auch nach dem 24.12.", "ohneHeiligabend": "nächster Werktag, der 24.12. zählt",
    "ruht": "nächster Werktag; Pause im Sommer und zu Weihnachten nur in manchen Verfahren", "keine": "rückt nicht",
    "nichtErfasst": "hier nicht geprüft, früher handeln", "offen": "nicht sicher, früher handeln",
}
EINHEIT = {"tage": ("Tag", "Tage"), "wochen": ("Woche", "Wochen"), "monate": ("Monat", "Monate"), "jahre": ("Jahr", "Jahre")}
# Je Zeile: Kennung, Anlass, Versäumt-Zelle, Linktexte (Paragraph), Dokumentnummern, Modulpfade. Dauer, Beginn und freie Tage stehen nur
# im Modul. Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("bescheidbeschwerde", "Beschwerde gegen einen Bescheid an das Verwaltungsgericht", "Wiedereinsetzung", "§ 7 VwGVG", "NOR40235305", "VwGVG/Beschwerde"),
    ("polizeibeschwerde", "Beschwerde gegen Zwang oder Verhalten der Polizei", "Wiedereinsetzung", "§ 88 SPG", "NOR40154257", "SPG/Beschwerde"),
    ("einspruchStrafverfuegung", "Einspruch gegen eine Strafverfügung", "Die Strafe wird vollstreckt; Wiedereinsetzung", "§ 49 VStG", "NOR40205647", "VStG/Strafverfahren"),
    ("anonymverfuegung", "Anonymverfügung bezahlen", "Sie wird gegenstandslos, die Behörde ermittelt weiter", "§ 49a VStG", "NOR40280810", "VStG/Strafverfahren"),
    ("organmandat", "Organstrafverfügung bezahlen", "Gilt als verweigert, es folgt eine Anzeige", "§ 50 VStG", "NOR40280811", "VStG/Strafverfahren"),
    ("vorstellung", "Vorstellung gegen einen Mandatsbescheid", "Wiedereinsetzung", "§ 57 AVG", "NOR40280800", "AVG/Erlassung"),
    ("vorlageantrag", "Vorlageantrag gegen eine Beschwerdevorentscheidung", "Wiedereinsetzung", "§ 15 VwGVG", "NOR40235309", "VwGVG/Vorverfahren"),
    ("sozialhilfeBeschwerdeBgld", "Burgenland: Beschwerde gegen einen Bescheid über Sozialhilfe (bei der zuständigen Behörde)", "Wiedereinsetzung", "§ 43 Bgld. SHG 2024", "LBG40026485", "BgldSHG/Verfahren"),
    ("sozialhilfeBescheidBgld", "Burgenland: schriftlichen Bescheid verlangen, wenn eine einmalige Leistung Ihren Bedarf deckt oder Ihre Sozialhilfe erhöht, verringert, gekürzt oder eingestellt wurde (bei Leistungen mit Rechtsanspruch)", "Die Behörde muss keinen Bescheid mehr erlassen", "§ 42 Bgld. SHG 2024", "LBG40026484", "BgldSHG/Verfahren"),
    ("geldstrafeZahlen", "Verwaltungsstrafe bezahlen, wenn sie rechtskräftig ist", "Mahnung, dann wird vollstreckt", "§ 54b VStG", "NOR40280812", "VStG/GeldstrafenKosten54b"),
    ("finanzamtBeschwerde", "Beschwerde gegen einen Bescheid des Finanzamts", "Wiedereinsetzung (§ 308 BAO)", "§ 245 BAO", "NOR40274688", "BAO/Beschwerde"),
    ("finanzamtVorlage", "Vorlageantrag an das Bundesfinanzgericht", "Wiedereinsetzung (§ 308 BAO)", "§ 264 BAO", "NOR40189978", "BAO/Beschwerde"),
    ("arbeitnehmerveranlagung", "Arbeitnehmerveranlagung beantragen", "Der Antrag ist verspätet", "§ 41 EStG", "NOR40282688", "EStG/Veranlagung"),
    ("steuerNachzahlung", "Nachzahlung aus einem Steuerbescheid", "Säumniszuschlag", "§ 210 BAO", "NOR40013957", "BAO/Saeumnis"),
    ("finanzAufhebung", "Falschen Finanzamtsbescheid ohne Beschwerde aufheben lassen (Antrag)", "Die Aufhebung ist in der Regel nicht mehr möglich", "§ 299 BAO + § 302", "NOR40282809 NOR40145133", "BAO/Aufhebung299"),
    ("baoAnzeige", "Dem Finanzamt melden, dass Ihre Steuerpflicht beginnt, sich ändert oder endet (etwa neuer Betrieb)", "Die Bestimmung nennt keine eigene Folge", "§ 121 BAO", "NOR40104655", "BAO/Anzeigen"),
    ("schenkungsmeldung", "Schenkung über der Wertgrenze dem Finanzamt melden", "Wer vorsätzlich nicht meldet, riskiert bis 10 % des Werts Geldstrafe (§ 49a FinStrG)", "§ 121a BAO", "NOR40274641", "BAO/Schenkungsmeldung"),
    ("abrechnungsbescheid", "Streit, ob eine Abgabe richtig verbucht oder bezahlt ist: Abrechnungsbescheid beantragen", "Der Antrag ist nicht mehr zulässig", "§ 216 BAO", "NOR40062330", "BAO/Gebarung213"),
    ("grestEhewohnung", "Grunderwerbsteuerfreie neue Ehewohnung: beziehen und die alte aufgeben (dann fünf Jahre benützen)", "Die Befreiung entfällt", "§ 3 GrEStG", "NOR40269927", "GrEStG/Ehewohnung"),
    ("lenkerauskunft", "Schriftlich gefragt, wer Ihr Auto gelenkt hat: Lenkerauskunft geben", "Geldstrafe bis 10 000 Euro", "§ 103 KFG", "NOR40253991", "KFG/Lenkerauskunft"),
    ("abschleppen", "Abgeschlepptes Auto abholen (ohne Kennzeichen, weggeworfen oder aus der Abschleppzone: nur 2 Monate)", "Das Auto kann dem Straßenerhalter gehören", "§ 89a StVO", "NOR40245692", "StVO/Abschleppen"),
    ("kennzeichenHinterlegt", "Hinterlegte Kennzeichen wieder abholen oder neu hinterlegen", "Die Zulassung ist erloschen", "§ 52 KFG", "NOR40180865", "KFG/Kennzeichentafeln"),
    ("auslandskennzeichen", "Auto mit ausländischem Kennzeichen in Österreich zulassen, wenn Sie hier wohnen", "Fahren ist verboten, Kennzeichen und Zulassungsschein sind abzuliefern", "§ 82 KFG", "NOR40277038", "KFG/AuslaendischesKennzeichen"),
    ("pickerlMangel", "Beim Pickerl durchgefallen (schwerer Mangel): Auto reparieren und neu prüfen lassen", "Fahren ist verboten; gilt das alte Pickerl kürzer, schon früher", "§ 57a KFG", "NOR40279590", "KFG/Pickerlpruefung"),
    ("fahrtschreiberPruefen", "Fahrtschreiber im Bus oder schweren Lkw prüfen lassen (nach Einbau, Reparatur oder anderem Reifenumfang erneut)", "Strafe möglich; den Nachweis müssen Sie beim Pickerl vorlegen", "§ 24 KFG", "NOR40279607", "KFG/TachoUndKilometerstand"),
    ("kraftstoffprobe", "Ihre Kraftstoffprobe hat nicht entsprochen (Tankstelle, Händler): Vergleichsmenge für eine eigene Untersuchung abholen", "Danach ist die Vergleichsmenge nicht mehr sicher erhältlich", "§ 11 KFG", "NOR40277002", "KFG/Kraftstoffe"),
    ("wunschkennzeichenZahlen", "Wunschkennzeichen reserviert: die 200 Euro zahlen", "Der Antrag gilt als zurückgezogen", "§ 48a KFG", "NOR40277029", "KFG/Kennzeichen"),
    ("wunschkennzeichenVerlaengern", "Wunschkennzeichen verlängern (Antrag frühestens sechs Monate vor dem Ende)", "Das Recht auf das Kennzeichen erlischt", "§ 48a KFG", "NOR40277029", "KFG/Kennzeichen"),
    ("nachschulung", "In der Probezeit angeordnete Nachschulung machen", "Die Lenkberechtigung wird bis zur Nachschulung entzogen", "§ 4 FSG", "NOR40277333", "FSG/Probezeit4"),
    ("zweitePhaseB", "Alle Stufen der zweiten Ausbildungsphase machen (B)", "Verständigung; nach 4 Monaten Nachfrist Anordnung und ein Jahr mehr Probezeit", "§ 4c FSG", "NOR40277400", "FSG/Mehrphasen4a"),
    ("zweitePhaseMotorrad", "Alle Stufen der zweiten Ausbildungsphase machen (Motorrad)", "Verständigung; nach 4 Monaten Nachfrist Anordnung und ein Jahr mehr Probezeit", "§ 4c FSG", "NOR40277400", "FSG/Mehrphasen4a"),
    ("stufenAnordnung", "Fehlende Stufen der zweiten Ausbildungsphase nach der Anordnung machen", "Die Lenkberechtigung wird bis zur Absolvierung entzogen", "§ 4c FSG", "NOR40277400", "FSG/Mehrphasen4a"),
    ("theoriepruefung", "Praktische Fahrprüfung nach bestandener Theorieprüfung ablegen", "Die Theorieprüfung ist neu abzulegen", "§ 11 FSG", "NOR40277401", "FSG/Pruefung"),
    ("code111Anrechnung", "Einheiten aus der Ausbildung für A2 oder A auf den Code 111 (kleine Motorräder mit B) anrechnen lassen; bis wann die 18 Monate reichen müssen, ist nicht gesagt, mit einem Antrag innerhalb dieser Zeit sind Sie in jedem Fall rechtzeitig", "Die Einheiten werden nicht mehr angerechnet", "§ 7 FSG-DV", "NOR40228843", "FSGDV/MotorradAusbildung7"),
    ("pruefungsabsage", "Praktische Fahrprüfung absagen: bis 12 Uhr am Tag vorher, bei Fahrschule, Behörde oder Prüfungsstelle", "Die halbe Prüfungsgebühr ist trotzdem zu zahlen", "§ 15 FSG-PV", "NOR40156564", "FSGPV/Pruefungsgebuehr15"),
    ("vorlaeufigerFuehrerschein", "Mit dem vorläufigen Führerschein fahren (nur in Österreich, mit Lichtbildausweis)", "Er gilt nicht mehr; die Frist kann nicht verlängert werden", "§ 13 FSG", "NOR40277339", "FSG/Pruefung"),
    ("verlustBestaetigung", "Mit der Bestätigung der Verlustanzeige statt des Führerscheins fahren (in Österreich; ob sie im Ausland genügt, sagt das Gesetz nicht; nur solange der neue nicht ausgestellt ist)", "Sie dürfen ohne Führerschein nicht mehr fahren", "§ 14 FSG", "NOR40277402", "FSG/Meldungen"),
    ("feststellungsbescheid", "Feststellungsbescheid über einen Führerschein mit Befristung, Beschränkung oder Auflage beantragen", "Kein Bescheid mehr auf Antrag", "§ 13 FSG", "NOR40277339", "FSG/Pruefung"),
    ("weiterfahrenBefristung", "Nach Ablauf der Befristung weiterfahren (Antrag vorher gestellt, Verspätung nicht Ihre Schuld, nur in Österreich; ein abweisender Bescheid beendet das früher)", "Sie dürfen nicht mehr fahren", "§ 8 FSG", "NOR40277336", "FSG/Gesundheit8"),
    ("gutachtenAlter", "So alt darf das ärztliche Gutachten höchstens sein, wenn die Behörde entscheidet", "Sie brauchen ein neues Gutachten", "§ 8 FSG", "NOR40277336", "FSG/Gutachten"),
    ("kontrollbefund", "Befund der vorgeschriebenen ärztlichen Kontrolluntersuchung vorlegen (Woche nach der gesetzten Frist)", "Die Auflage gilt als nicht eingehalten; die Verkehrszuverlässigkeit steht in Frage", "§ 7 FSG", "NOR40236370", "FSG/Zuverlaessigkeit7"),
    ("auslandsFuehrerschein", "Nach dem Umzug nach Österreich mit einem Führerschein aus einem Nicht-EWR-Staat fahren (mit Verlängerung durch die Behörde 12 Monate)", "Sie dürfen nicht mehr fahren; Verwaltungsübertretung. Ausgenommen: Vertriebene aus der Ukraine mit vorübergehendem Schutz und Inhaber einer Legitimationskarte", "§ 23 FSG", "NOR40277411", "FSG/AuslaendischerFuehrerschein23"),
    ("auslandsFuehrerscheinEinreise", "Ohne Wohnsitz in Österreich mit einem Führerschein aus einem Nicht-EWR-Staat fahren", "Sie dürfen nicht mehr fahren. Ausgenommen: Vertriebene aus der Ukraine mit vorübergehendem Schutz und Inhaber einer Legitimationskarte", "§ 23 FSG", "NOR40277411", "FSG/AuslaendischerFuehrerschein23"),
    ("auslandsFuehrerscheinLkw", "Nach dem Umzug nach Österreich mit einem ausländischen Führerschein für Lkw oder Bus (C, D) aus einem EWR-Staat fahren", "Diese Klassen enden (früher, wenn der Führerschein früher endet)", "§ 20 FSG", "NOR40277410", "FSG/Lastwagen20"),
    ("fuehrerscheinAblauf", "Gültigkeit des Führerscheins (Auto, Motorrad, Moped); die Lenkberechtigung bleibt", "Der Führerschein ist abgelaufen; in Österreich dürfen Sie weiterfahren, außer eine andere Befristung ist abgelaufen", "§ 17a FSG", "NOR40277407", "FSG/Gueltigkeit17a"),
    ("lenkberechtigungLkw", "Lenkberechtigung für Lkw oder Bus (C, D) verlängern", "Die Berechtigung endet", "§ 17a FSG", "NOR40277407", "FSG/Gueltigkeit17a"),
    ("internationalFuehrerschein", "Gültigkeit des internationalen Führerscheins nach dem Wiener Übereinkommen (ausgestellt ab dem 1. September 2026)", "Er gilt nicht mehr; nach den Übereinkommen von Paris und Genf schon nach einem Jahr. Wurde Ihr Schein vor dem 1. September 2026 ausgestellt, galt er nach altem Recht nur ein Jahr; ob er seither wieder gilt, ist offen", "§ 33 FSG", "NOR40277415", "FSG/AndereDokumente32"),
    ("heeresFuehrerschein", "Mit dem Heeresführerschein den zivilen Führerschein beantragen", "Kein Antrag mehr mit dem Heeresführerschein", "§ 22 FSG", "NOR40277347", "FSG/Heer22"),
    ("heeresFahrlehrer", "Als Heeresfahrlehrer die zivile Fahrlehrberechtigung beantragen (Heeresfahrschullehrer brauchen dafür noch ein Ausbildungsmodul)", "Kein Antrag mehr ohne die gewöhnliche Ausbildung", "§ 116 KFG", "NOR40279601", "KFG/Fahrlehrer"),
    ("uebungsfahrten", "Übungsfahrten mit Vater, Mutter oder einem anderen eingetragenen Begleiter, auch L17 (im Bescheid kann weniger stehen)", "Sie dürfen nicht mehr üben; für denselben Führerschein gibt es keine zweite Bewilligung", "§ 122 KFG", "NOR40251928", "KFG/Uebungsfahrten"),
    ("schulwiderspruch", "Entscheidung der Schule bekämpfen, etwa kein Aufsteigen oder eine nicht bestandene Prüfung (Widerspruch)", "Die Entscheidung der Schule bleibt", "§ 71 SchUG + § 74", "NOR40256599 NOR12124161", "SchUG/Widerspruch"),
    ("schulbeschwerde", "Wiederholungsprüfung nicht bestanden, Widerspruch abgewiesen: Beschwerde an das Verwaltungsgericht", "Der Bescheid wird rechtskräftig", "§ 73 SchUG", "NOR40273733", "SchUG/Entscheidungsfristen"),
    ("schugbkvWiderspruch", "Entscheidung einer Schule für Berufstätige oder eines Kollegs bekämpfen (Widerspruch, nicht per E-Mail; in derselben Frist auch eine schriftliche Ausfertigung verlangen, wenn nicht alles bewilligt wurde)", "Die Entscheidung der Schule bleibt", "§ 62 SchUG-BKV + § 61", "NOR40150790 NOR40264644", "SchUGBKV/Verfahren"),
    ("schugbkvFernbleiben", "Schule für Berufstätige oder Kolleg: nach der schriftlichen Aufforderung wegen unbegründeten Fehlens das Fehlen rechtfertigen und erklären, ob Sie bleiben wollen", "Ihr Schulbesuch endet, außer Sie haben rücksichtswürdige Gründe", "§ 45 SchUG-BKV + § 32", "NOR40119710 NOR40247618", "SchUGBKV/Beurteilung"),
    ("spitalRueckstandTirol", "Offene Rechnung eines Spitals in Tirol: Einspruch gegen den Rückstandsausweis (amtliche Aufstellung der Schuld, gegen Patient oder Begleitperson)", "Der Ausweis kann zwangsweise eingetrieben werden", "§ 43 Tir KAG", "LTI40043619", "TirKAG/Gebuehren"),
    ("spitalZinsen", "Spitalsrechnung zahlen, bevor Verzugszinsen anfallen (öffentliche und gemeinnützige Spitäler; fällig ist sie sofort, maßgeblich ist das Landesgesetz)", "Das Spital kann gesetzliche Verzugszinsen verrechnen", "§ 32 KAKuG", "NOR40060882", "KAKuG/Gebuehren"),
    ("jagdpachtBgld", "Burgenland: als Grundeigentümer den Anteil am Jagdpachtgeld abholen (mit wichtigem Grund bis drei Monate länger)", "Der Anteil kann nicht mehr abgeholt werden", "§ 50 Bgld. JagdG", "LBG40026684", "BgldJagdG/Pachtbetrag"),
    ("jagdWiderspruchSbg", "Salzburg, Grundeigentümer: gegen die Vergabe der Gemeinschaftsjagd ohne Versteigerung Widerspruch beim Gemeindeamt erheben (schriftlich oder mündlich zu Protokoll)", "Widerspricht nicht mindestens die Hälfte der Eigentümer oder der Fläche, gilt die Zustimmung als erteilt", "§ 30 Sbg. Jagdgesetz", "LSB40016903", "SbgJagdG/Verpachtung"),
    ("jagdKautionSbg", "Salzburg, Pächter einer Gemeinschaftsjagd: die Kaution in Höhe eines Jahrespachtzinses leisten", "Auf Antrag kann die Jagdbehörde den Pachtvertrag auflösen", "§ 32 Sbg. Jagdgesetz", "LSB40016905", "SbgJagdG/Verpachtung"),
    ("waehlerverzeichnisBerichtigung", "Nationalratswahl: Sie fehlen im Wählerverzeichnis oder stehen falsch darin (Berichtigungsantrag bei der Gemeinde, solange das Verzeichnis aufliegt)", "Wer nicht im Verzeichnis steht, kann nicht wählen", "§ 28 NRWO", "NOR40188340", "NRWO/Waehlerverzeichnis"),
    ("waehlerverzeichnisBeschwerde", "Nationalratswahl: Beschwerde gegen die Entscheidung über das Wählerverzeichnis (schriftlich bei der Gemeinde)", "Die Entscheidung bleibt bestehen", "§ 32 NRWO", "NOR40152564", "NRWO/Waehlerverzeichnis"),
    ("wahlkarteAntrag", "Nationalratswahl: Wahlkarte schriftlich beantragen, der Antrag muss eingelangt sein (mündlich bis zum zweiten Tag vorher, 12 Uhr; zur Briefwahl muss sie am Wahltag bis 17 Uhr einlangen)", "Mündlich geht es noch bis zum zweiten Tag vorher", "§ 39 NRWO", "NOR40250834", "NRWO/Wahlkarte"),
    ("wahlbehoerdeEntschaedigungAntrag", "Nationalratswahl, Mitglied einer Wahlbehörde: Feststellungsantrag zu Grund und Höhe der Entschädigung bei der zuständigen Gebietskörperschaft, er muss bis dahin einlangen", "Keine Feststellung mehr", "§ 20 NRWO", "NOR40250820", "NRWO/Beschluesse"),
    ("wahlkartenAuskunft", "Nationalratswahl: bei der Gemeinde fragen, ob für Sie eine Wahlkarte ausgestellt wurde (Sie stehen im Wählerverzeichnis)", "Danach gibt es keinen Anspruch auf Auskunft", "§ 40 NRWO", "NOR40250835", "NRWO/Vorbereitung"),
    ("zivildienstWiderruf", "Zivildiensterklärung widerrufen", "Erst wieder, wenn der Dienst vorzeitig endet; nach vollständig geleistetem Zivildienst nicht mehr", "§ 6 ZDG", "NOR40211696", "ZDG/Widerruf"),
    ("zivildienstAufnahme", "Zivildienst: für den Polizeidienst aufgenommen werden und die Aufnahme nachweisen", "Ohne Aufnahme sind Sie wieder zivildienstpflichtig; ob ein fehlender Nachweis allein genügt, ist offen", "§ 6b ZDG", "NOR40282450", "ZDG/Erloeschen"),
    ("zivildienstVerlaengerungAntrag", "Zivildienst freiwillig verlängern: Antrag stellen (nur mit Zustimmung der Einrichtung)", "Die freiwillige Verlängerung ist nicht mehr möglich", "§ 7b ZDG", "NOR40282473", "ZDG/Verlaengerung"),
    ("zivildienstNachweisFreiwillig", "Statt Zivildienst Freiwilligendienst geleistet: Abschluss mit dem Zertifikat des Trägers bei der Zivildienstserviceagentur nachweisen", "Die Bestimmung nennt keine eigene Folge. Wer das Zertifikat nicht bis zum 30. Geburtstag vorlegt, bekommt die Zeit nach § 12c Abs 2 ZDG nicht angerechnet", "§ 22 ZDG", "NOR40282459", "ZDG/Freiwilligendienst"),
    ("zivildienstNachweisErsatz", "Freiwilligendienst vorzeitig beendet: ehrenamtliche Ersatzleistung mit Bescheinigung nachweisen", "Die Bestimmung nennt keine eigene Folge", "§ 22 ZDG", "NOR40282459", "ZDG/Freiwilligendienst"),
    ("zivildienstErsatzVereinbarung", "Zivildienst auf elf Monate verlängert: Vereinbarung über 400 ehrenamtliche Stunden vorlegen, damit die Zuweisung nach neun Monaten endet", "Es bleibt bei elf Monaten", "§ 12c ZDG", "NOR40282456", "ZDG/Verlaengerung"),
    ("freiwJahrEhrenamtVereinbarung", "Freiwilliges Sozialjahr (ab 2027): mit dem Träger eine Vereinbarung über bis zu 400 ehrenamtliche Stunden schließen, die auf die 2000 Stunden angerechnet werden", "Diese Variante steht dann nicht offen", "§ 7a FreiwG", "NOR40282536", "FreiwG/Sozialjahr"),
    ("freiwJahrEhrenamtNachweis", "Freiwilliges Sozialjahr mit ehrenamtlichen Stunden (ab 2027): die erbrachten Stunden mit Bescheinigung bei der Zivildienstserviceagentur nachweisen", "Die Bestimmung nennt keine eigene Folge", "§ 7a FreiwG", "NOR40282536", "FreiwG/Sozialjahr"),
    ("zivildienstErklaerungSperre", "Nach einem Widerruf wieder eine Zivildiensterklärung abgeben", "Bis dahin ruht dieses Recht", "§ 6 ZDG", "NOR40211696", "ZDG/Widerruf"),
    ("waffenverbotZivildienst", "Zivildienstpflichtige: Waffenverbot", "Bis dahin dürfen Sie bestimmte Waffen nicht erwerben oder besitzen und keine Schusswaffen führen; Ausnahmen sind möglich. Die 20 Jahre rechnen wir ab 29. Dezember 2026, weil das Bundesgesetzblatt keinen Tag nennt ([Fehlerseite](fehler/zdg-76c-abs-39-xx-xxxx-202x.md)). Bis 28. Dezember 2026 dauerte das Verbot 15 Jahre; waren diese schon vor dem 29. Dezember 2026 vorbei, sagt das Gesetz nicht, ob das Verbot wieder gilt: fragen Sie vor einem Erwerb bei der Behörde nach", "§ 5 ZDG", "NOR40282449", "ZDG/Zivildiensterklaerung"),
    ("wettenSelbstsperre", "Wien: Selbstsperre für Wetten aufheben lassen (frühestens)", "Vorher gibt es keine Aufhebung, danach nur auf Ihr Verlangen", "§ 19 Wiener Wettengesetz", "LWI40012705", "WrWettG/Spielerschutz"),
    ("wettenSelbstsperreKtn", "Kärnten: Selbstsperre für Wetten aufheben lassen (frühestens)", "Vorher gibt es keine Aufhebung, danach nur auf Ihr schriftliches Verlangen", "§ 9b K-TBWG", "LKT40014418", "KrntTBWG/Wettschutz"),
    ("zufahrtBurgenland", "Burgenland: auf die Zustimmung zu einer Zufahrt an eine Straße warten", "Schweigen ist keine Zustimmung; Sie können dann bei der Behörde eine Ausnahmebewilligung beantragen", "§ 35 Bgld. Straßengesetz", "LBG40007624", "BgldStrG/Benuetzung"),
    ("stmkJagdschutzKurs", "Jagdschutzorgan in der Steiermark: der Behörde eine Bestätigung über einen Weiterbildungskurs der letzten fünf Jahre vorlegen", "Die Bestellung erlischt", "§ 34 Stmk JagdG", "LST40032039", "StmkJagdG/Jagdschutz"),
    ("tirJagdschutzFortbildung", "Jagdschutzorgan in Tirol: mindestens sechs Stunden Fortbildung besuchen (bei triftigen Gründen kann die Behörde verlängern)", "Die Bestellung ist zu widerrufen", "§ 33a TJG + § 34", "LTI40051032 LTI40052254", "TirJagdG/Jagdschutz"),
    ("gemeindegutBeitrag", "Tirol: den in Rechnung gestellten Beitrag für das Gemeindegut zahlen (nicht bei Gemeindegut, das als Agrargemeinschaft reguliert ist)", "Der Betrag ist rückständig; die Bestimmung nennt keine eigene Folge", "§ 72 TGO", "LTI40033545", "TirGO/Gemeindegut"),
    ("ooeZaunZustimmung", "Oberösterreich: auf die Zustimmung zu Zaun, Hecke oder anderem Bauwerk neben der Straße warten", "Schweigen ist keine Zustimmung; danach entscheidet die Behörde mit Bescheid", "§ 18 Oö. Straßengesetz", "LOO40024696", "OoeStrG/Bauwerksverfahren"),
    ("dsgBeschwerde", "Datenschutz verletzt: Beschwerde bei der Datenschutzbehörde", "Die Beschwerde wird zurückgewiesen", "§ 24 DSG", "NOR40262693", "DSG/Grundrecht"),
    ("gewoRuhen", "Gewerbe ruhen lassen oder wieder aufnehmen: der Wirtschaftskammer anzeigen", "Verwaltungsstrafe möglich (§ 368 GewO)", "§ 93 GewO", "NOR40224719", "GewO/RuhenUndVersicherung93"),
    ("gewoGeschaeftsfuehrer", "Gewerberechtlicher Geschäftsführer ist weg: neuen bestellen (bei Gefahr kürzer)", "Das Gewerbe darf nicht weiter ausgeübt werden", "§ 9 GewO", "NOR40084828", "GewO/Voraussetzungen8"),
    ("campVerzeichnisSbg", "Salzburg, Campingplatz mit Mobilheimen: der Behörde auf Verlangen das Verzeichnis der Stellplätze schicken (höchstens einen Monat alt)", "Verwaltungsstrafe möglich (§ 15 S.CampG)", "§ 7c S.CampG", "LSB40031101", "SbgCampG/Uebergang"),
    ("campWohnmobilSbg", "Salzburg, Wohnmobil-Campingplatz: vor dem Betrieb anzeigen und warten (früher nur, wenn die Behörde schriftlich mitteilt, dass sie nicht untersagt)", "Vorher darf der Betrieb nicht beginnen; ohne Anzeige ist er strafbar", "§ 12a S.CampG", "LSB40031107", "SbgCampG/Verfahren"),
    ("campAltbestandSbg", "Salzburg: Wohnwagen und Wohnmobile samt Zubehör, die am 1. Oktober 2022 auf dem Campingplatz standen und dem alten Recht entsprachen, an die Regeln von 2022 zu Aufstellung und Bauten anpassen", "Die Regeln gelten dann auch für diese Fahrzeuge", "§ 16 S.CampG", "LSB40031106", "SbgCampG/Uebergang"),
    ("campMobilheimAnteilSbg", "Salzburg, Campingplatz, der am 1. Oktober 2022 schon auf mehr als 30 % der Stellplätze Mobilheime hatte: die Grenze einhalten (bis dahin darf die Überschreitung nicht wachsen)", "Die alte Überschreitung ist dann nicht mehr geduldet", "§ 16 S.CampG", "LSB40031106", "SbgCampG/Uebergang"),
    ("seilbahnPruefung", "Seilbahn oder Schlepplift in Österreich betreiben: wiederkehrend überprüfen lassen (bis zu ein halbes Jahr früher oder später)", "Ohne Überprüfung im halben Jahr danach und ohne rechtzeitigen Antrag stellt die Behörde den Betrieb ein", "§ 49 SeilbG + § 3 SeilbÜV", "NOR40209235 NOR40176324", "SeilbG/Betrieb"),
    ("seilbahnPruefungVerlaengerung", "Seilbahn oder Schlepplift in Österreich: Verlängerung beantragen, wenn die Überprüfung auch bis ein halbes Jahr nach der Fälligkeit nicht gelingt", "Die Behörde stellt den Betrieb ein, bis ein Prüfbericht vorliegt", "§ 3 SeilbÜV", "NOR40176324", "SeilbG/Betrieb"),
    ("fezgBefristung", "Telefonzuschuss (Zuschuss zur Fernsprechrechnung): vor dem Ende der Befristung im Bescheid neu beantragen (höchstens so lange gilt er)", "Der Zuschuss läuft aus", "§ 5 FeZG", "NOR40125549", "FeZG/Zuschuss"),
    ("musterErneuern", "Musterschutz verlängern: Erneuerungsgebühr zahlen (ab einem Jahr vor dem Monatsende möglich; danach nur mit 20 % Zuschlag)", "Die Verlängerung ist nicht mehr möglich", "§ 6 MuSchG + § 21 PAG", "NOR40044449 NOR40125537", "MusterSchG/Schutzdauer"),
    ("halblAnmelden", "Schutz für eine Topographie eines Halbleitererzeugnisses beim Patentamt anmelden, nachdem Sie sie verwertet haben", "Es gibt keinen Schutz", "§ 8 HlSchG", "NOR12034555", "HalblSchG/Schutzbeginn"),
    ("zahlungsbefehl", "Einspruch gegen einen Zahlungsbefehl", "Der Zahlungsbefehl kann vollstreckt werden; Wiedereinsetzung", "§ 248 ZPO", "NOR40030230", "ZPO/Notfristen464"),
    ("klagebeantwortung", "Klagebeantwortung", "Versäumungsurteil auf Antrag der Gegenseite", "§ 230 ZPO", "NOR40030213", "ZPO/Klage226"),
    ("versaeumungWiderspruch", "Widerspruch gegen ein Versäumungsurteil, weil die Klagebeantwortung fehlte", "Das Urteil bleibt; Wiedereinsetzung", "§ 397a ZPO", "NOR40030256", "ZPO/Versaeumungsurteil396"),
    ("berufung", "Berufung gegen ein Urteil", "Das Urteil wird rechtskräftig; Wiedereinsetzung", "§ 464 ZPO", "NOR12039811", "ZPO/Notfristen464"),
    ("rekurs", "Rekurs gegen einen Beschluss (Regelfall)", "Wiedereinsetzung", "§ 521 ZPO", "NOR40105052", "ZPO/Rekursverfahren521"),
    ("wiedereinsetzung", "Wiedereinsetzung beantragen", "Es bleibt bei der Säumnis", "§ 148 ZPO", "NOR12020281", "ZPO/VersaeumungWiedereinsetzung"),
    ("besitzstoerung", "Besitzstörung einklagen", "Die Besitzstörungsklage ist verspätet", "§ 454 ZPO", "NOR12020595", "ZPO/Besitzstoerung454"),
    ("notwegEntschaedigung", "Gerichtlich eingeräumter Notweg: die festgesetzte Entschädigung zahlen (bei besonderer Härte kann das Gericht auf Antrag länger Zeit geben)", "Ohne Nachweis der Zahlung oder Hinterlegung binnen vier Wochen trägt das Gericht ein Pfandrecht auf Ihrem Grundstück ein", "§ 14 Notwegegesetz", "NOR40046874", "NWG/Notweg"),
    ("strafurteil", "Strafurteil: Berufung oder Nichtigkeitsbeschwerde anmelden", "Das Rechtsmittel ist verloren", "§ 284 StPO + § 466", "NOR40267192 NOR40267205", "StPO/Beendigung"),
    ("exekutionEinspruch", "Einspruch gegen eine vereinfacht bewilligte Exekution (Titel fehlt oder passt nicht)", "Einspruch nicht mehr möglich", "§ 54c EO", "NOR40234037", "EO/Bewilligungsverfahren54b"),
    ("exekutionRekurs", "Rekurs gegen einen Beschluss im Exekutionsverfahren (Regelfall)", "Der Rekurs ist verspätet", "§ 65 EO", "NOR40234042", "EO/Rekurs65"),
    ("ioEroeffnung", "Zahlungsunfähig: die Eröffnung des Insolvenzverfahrens beantragen (ohne schuldhaftes Zögern, nach Naturkatastrophe 120 Tage)", "Die Bestimmung nennt keine eigene Folge", "§ 69 IO", "NOR40236931", "IO/Eroeffnungsantrag"),
    ("ioZahlungsplan", "Privatkonkurs: Zahlungsplan ohne Ihr Verschulden nicht mehr erfüllbar: neuen Zahlungsplan beantragen", "Ein neuer Zahlungsplan kann so nicht mehr beantragt werden", "§ 198 IO", "NOR40236983", "IO/ZahlungsplanAenderung"),
    ("ioRekurs", "Rekurs gegen einen Beschluss im Insolvenzverfahren", "Der Beschluss wird rechtskräftig", "§ 260 IO", "NOR40194070", "IO/InsolvenzRekurs"),
    ("kraftlosAnmeldung", "Jemand lässt eine verlorene Urkunde für kraftlos erklären: eigene Rechte daran bei Gericht anmelden (Inhaberpapiere: 1 Jahr; Lagerscheine mit Indossament: 2 Monate, frühestens ab Ende der Lagerzeit; sonst 6 Monate; nennt das Edikt eine andere Frist, sicherheitshalber die kürzere einhalten)", "Die Urkunde kann für kraftlos erklärt werden; bis zum Beschluss wird eine späte Anmeldung noch geprüft", "§ 7 KraftlG + § 8", "NOR12025225 NOR40046961", "KraftlG/Aufgebot"),
    ("einziehungErsatz", "Bei Gericht Hinterlegtes wurde für den Bund eingezogen (Beschluss ab Mai 2011): Ersatz in Geld verlangen, wenn Sie Anspruch auf Ausfolgung hatten", "Der Anspruch ist verjährt", "§ 13 VEG", "NOR40124407", "VEG/Einziehung"),
    ("verwahrnisAbholen", "Bei Gericht hinterlegte Sache nach Aufforderung abholen oder die Übersendung verlangen (Österreich)", "Die Sache kann verwertet oder vernichtet werden, auch ohne Einziehung", "§ 15 VEG + § 17", "NOR40124409 NOR40124411", "VEG/Einziehung"),
    ("verwahrnisEinziehung", "Bei Gericht Hinterlegtes ausfolgen lassen, bevor der Bund es einzieht (Wert bis 10 000 Euro: 1 Jahr ab der Hinterlegung; darüber 5 Jahre)", "Der Bund kann es einziehen; dann bleibt meist nur Ersatz in Geld", "§ 7 VEG + § 8", "NOR40124401 NOR40124402", "VEG/Einziehung"),
    ("starkstromAnrufung", "Enteignung für eine Starkstromleitung: die Entschädigung vom Gericht feststellen lassen", "Das Gericht kann nicht mehr angerufen werden", "§ 20 StWG 1968", "NOR40048277", "StWG/Enteignung"),
    ("onlineKauf", "Rücktritt beim Online-Kauf und beim Vertrag außerhalb der Geschäftsräume", "Ohne Belehrung läuft die Frist länger", "§ 11 FAGG", "NOR40162337", "FAGG/Ruecktrittsfrist"),
    ("ruecktrittUmstaende", "Rücktritt, weil ein Umstand ausbleibt, den der Unternehmer als wahrscheinlich dargestellt hat (etwa eine Förderung)", "Rücktritt nicht mehr möglich", "§ 3a KSchG", "NOR40204683", "KSchG/RuecktrittFristende"),
    ("kreditRuecktritt", "Rücktritt vom Verbraucherkredit (nicht Wohnkredit)", "Ohne Unterlagen läuft die Frist länger", "§ 25 VKrG", "NOR40278371", "VKrG/Verbraucherkredit"),
    ("gewaehrleistungWare", "Gewährleistung bei einer Ware (Verbraucherkauf)", "Rechte verjähren", "§ 10 VGG + § 28", "NOR40279639 NOR40237889", "VGG/Frist"),
    ("gewaehrleistungImmobilie", "Gewährleistung bei Haus oder Wohnung, auch bei Arbeiten daran (etwa Heizung, Fliesen)", "Rechte verjähren", "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung"),
    ("gewaehrleistungSonstige", "Gewährleistung bei Reparaturen beweglicher Sachen und beim Kauf von Privat", "Rechte verjähren", "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung"),
    ("tkgRufnummer", "Rufnummer nach Vertragsende mitnehmen: beim neuen Anbieter beantragen", "Die Mitnahme ist nicht mehr gesichert", "§ 119 TKG", "NOR40238577", "TKG/Wechsel"),
    ("abgbRueckgriff", "Als Händler nach eigener Gewährleistung beim Lieferanten Rückgriff nehmen", "Der Anspruch ist verjährt", "§ 933b ABGB", "NOR40237221", "VGG/Rueckgriff"),
    ("landpachtVerlaengerung", "Landpacht: beim Bezirksgericht beantragen, dass der Vertrag verlängert wird (befristeter Vertrag; endet die Pacht am Monatsletzten, zur Sicherheit schon am gleichen Tag zwei Monate davor, etwa am 30. Juli bei Ende 30. September)", "Der Antrag ist verspätet", "§ 10 LPachtG", "NOR12131363", "LPachtG/Kern"),
    ("landpachtNachKuendigung", "Landpacht: nach Kündigung, Übergabsauftrag oder Räumungsklage beim Bezirksgericht die Verlängerung beantragen", "Der Antrag ist verspätet", "§ 10 LPachtG", "NOR12131363", "LPachtG/Kern"),
    ("versRuecktritt", "Vom Versicherungsvertrag zurücktreten (Lebensversicherung: 30 Tage; online oder telefonisch abgeschlossen gilt anderes)", "Rücktritt nicht mehr möglich", "§ 5c VersVG", "NOR40279617", "VersVG/Beendigung"),
    ("erstpraemie", "Erste Prämie bezahlen (Polizze erhalten, Versicherung hat zur Zahlung aufgefordert und auf die Folgen hingewiesen)", "Rücktritt der Versicherung, kein Schutz", "§ 38 VersVG", "NOR12037672", "VersVG/Praemienverzug"),
    ("folgepraemie", "Laufende Prämie nach der Mahnung bezahlen (Frist laut Mahnung, mindestens; Gebäude-Feuer: mindestens 1 Monat)", "Kein Schutz, die Versicherung darf kündigen", "§ 39 VersVG", "NOR12037674", "VersVG/Praemienverzug"),
    ("versKlage", "Versicherung klagen, die schriftlich begründet abgelehnt und auf die Frist hingewiesen hat (nur noch bis Mai 2027; dann unsicher, früher klagen)", "Die Versicherung muss nicht zahlen", "§ 12 VersVG", "NOR40138454", "VersVG/Verjaehrung"),
    ("versVerjaehrung", "Geld aus einem Versicherungsvertrag einfordern", "Der Anspruch ist verjährt", "§ 12 VersVG", "NOR40138454", "VersVG/Verjaehrung"),
    ("selbstKrankenNahtlos", "Nach dem Ende der Krankenversicherung oder Mitversicherung die Selbstversicherung beantragen, damit sie nahtlos anschließt (Antrag bei der Österreichischen Gesundheitskasse; nicht nach einer Versicherung oder Mitversicherung nach GSVG oder BSVG)", "Die Versicherung beginnt erst am Tag nach dem Antrag", "§ 16 ASVG", "NOR40275015", "ASVG/FreiwilligeVersicherung16"),
    ("weiterPensionAntrag", "Sich nach dem Ausscheiden in der Pensionsversicherung weiterversichern (möglich bis zum Ende des sechsten Monats; mit 60 Versicherungsmonaten jederzeit)", "Die Weiterversicherung ist nicht mehr möglich", "§ 17 ASVG", "NOR40211020", "ASVG/FreiwilligeVersicherung16"),
    ("selbstGeringfuegigAntrag", "Erstmals bei geringfügiger Beschäftigung die Selbstversicherung beantragen, damit sie ab dem ersten Tag gilt (ohne Dienstleistungsscheck)", "Die Versicherung beginnt erst am Tag nach dem Antrag", "§ 19a ASVG", "NOR40088140", "ASVG/FreiwilligeVersicherung16"),
    ("beitragGeringfuegig", "Bei der Selbstversicherung wegen geringfügiger Beschäftigung den Monatsbeitrag zahlen (nach dem Ablauf des Monats, für den er gilt)", "Die Versicherung endet mit dem letzten bezahlten Monat", "§ 19a ASVG", "NOR40088140", "ASVG/FreiwilligeVersicherung16"),
    ("freiwilligeZwoelfMonate", "Beiträge für eine freiwillige Pensionsversicherung zahlen, damit der Monat zählt (nicht bei nachgekauften Zeiten nach § 18 oder § 18a; ein Verfahren über die Versicherung verlängert die Frist)", "Der Monat ist keine Beitragszeit", "§ 225 ASVG", "NOR40264352", "ASVG/Beitragszeiten225"),
    ("nachkaufZahlen", "Schul- und Studienzeiten für die Pension nachkaufen: den ganzen Betrag zahlen (ohne vereinbarte Teilbeträge)", "Die Höhe des Beitrags wird neu festgesetzt", "§ 227 ASVG", "NOR40124981", "ASVG/Ersatzzeiten227"),
    ("nachentrichtung68aZahlen", "Auf Ihren Antrag vorgeschriebene, verjährte Pensionsbeiträge zahlen, damit sie auch nach dem Stichtag zählen (§ 68a)", "Sie sind für diese Pension unwirksam", "§ 230 ASVG", "NOR40070988", "ASVG/VersicherungsmonatPension231"),
    ("krankmeldung", "Arbeitsunfähigkeit wegen Krankheit der Krankenkasse melden, damit das Krankengeld nicht ruht", "Das Krankengeld ruht bis zur Meldung", "§ 143 ASVG", "NOR40206228", "ASVG/Krankengeld"),
    ("versPolizze", "Versicherungsschein weicht vom Antrag ab: schriftlich widersprechen", "Die Abweichung gilt als genehmigt, wenn der Versicherer darauf hingewiesen hat", "§ 5 VersVG", "NOR40138449", "VersVG/Versicherungsschein"),
    ("versGruppe", "Aus der Gruppen-Krankenversicherung ausgeschieden: als Einzelversicherung fortsetzen", "Das Recht erlischt (nicht, solange der Versicherer nicht hingewiesen hat)", "§ 178m VersVG", "NOR12037723", "VersVG/KrankenAnpassung"),
    ("versHaftpflicht", "Haftpflichtversicherung: melden, was Sie haftbar machen könnte, und jeden Anspruch", "Der Versicherer kann leistungsfrei werden", "§ 153 VersVG", "NOR12026576", "VersVG/HaftpflichtMeldung"),
    ("kovgKrankengeld", "Kriegsopferversorgung: nach dem Ende der Leistungspflicht der Krankenkasse das Krankengeld geltend machen (wenn Sie pflicht- oder freiwillig krankenversichert sind)", "Für die zurückliegende Zeit gibt es kein Geld", "§ 26 KOVG", "NOR40210394", "KOVG/Heilfuersorge"),
    ("kovgRuhen", "Kriegsopferversorgung: nach Wegfall des Grundes für das Ruhen einer Leistung den Bescheid darüber beantragen", "Es wird kein Bescheid über das Ruhen erlassen", "§ 29 KOVG", "NOR40035573", "KOVG/Ruhen"),
    ("unfallGesamtverguetung", "Nach dem Ende einer Gesamtvergütung die Versehrtenrente beantragen, damit sie ab dem Folgetag gebührt (nach Arbeitsunfall oder Berufskrankheit; nur wenn die Voraussetzungen für eine Rente dann noch erfüllt sind)", "Die Rente gebührt erst ab dem Tag des Antrags", "§ 209 ASVG", "NOR12093703", "ASVG/Rentenanfall204"),
    ("witwenpensionWeitergewaehrung", "Die befristete Witwen(Witwer)pension weitergewähren lassen (nur wer beim Ablauf invalid ist)", "Die Pension wird nicht weitergewährt", "§ 258 ASVG", "NOR40264355", "ASVG/Witwenpension258"),
    ("hinterbliebenenpensionAntrag", "Witwen-, Witwer- oder Waisenpension beantragen, damit sie ab dem Tag nach dem Tod gilt (bei Minderjährigen und eingeschränkter Geschäftsfähigkeit läuft die Frist länger)", "Die Pension gibt es erst ab dem Antrag", "§ 86 ASVG", "NOR40264341", "ASVG/Pensionsanfall86"),
    ("pensionAntrag", "Pension (auch Invaliditätspension) beantragen, damit sie ab dem Monatsersten nach Erfüllung der Voraussetzungen gilt (bei Invalidität müssen Sie die Tätigkeit zusätzlich aufgeben oder karenzieren, außer mit Pflegegeld ab Stufe 3)", "Die Pension gibt es erst ab dem Stichtag des Antrags", "§ 86 ASVG", "NOR40264341", "ASVG/Pensionsanfall86"),
    ("mieterKuendigung", "Kündigung bei monatlicher Miete (wenn nichts anderes vereinbart ist): so lange vor dem Kündigungstermin zustellen", "Zu diesem Termin ist es zu spät", "§ 560 ZPO", "NOR12020706", "ZPO/Aufkuendigung560"),
    ("aufkuendigungEinwendungen", "Einwendungen gegen eine gerichtliche Aufkündigung", "Die Aufkündigung wird rechtskräftig; Wiedereinsetzung", "§ 562 ZPO", "NOR12039902", "ZPO/Aufkuendigung560"),
    ("mietzinsUeberpruefung", "Zu hohen Mietzins überprüfen lassen (befristet: mindestens bis sechs Monate nach Ende oder Umwandlung)", "Die Unwirksamkeit kann nicht mehr geltend gemacht werden", "§ 16 MRG", "NOR40273694", "MRG/Mietzins"),
    ("wohnungszusage", "Wohnung oder Haus am Tag der ersten Besichtigung zugesagt: zurücktreten", "Rücktritt nicht mehr möglich", "§ 30a KSchG", "NOR40162138", "KSchG/Immobiliengeschaefte"),
    ("wegBeschluss", "Beschluss der Wohnungseigentümer anfechten (Formfehler, Gesetzwidrigkeit, fehlende Mehrheit)", "Der Beschluss bleibt", "§ 24 WEG", "NOR40240614", "WEG/Minderheit"),
    ("wegVerwaltung", "Beschluss über eine außerordentliche Verwaltung bekämpfen (nicht vorher verständigt: 6 Monate)", "Der Beschluss bleibt", "§ 29 WEG", "NOR40240617", "WEG/Minderheit"),
    ("mietErsatz", "Als Mieter Ersatz für wesentliche Verbesserungen (Heizung, Bad) beim Vermieter schriftlich mit Rechnungen anzeigen", "Kein Ersatz mehr", "§ 10 MRG", "NOR40080532", "MRG/VeraenderungErsatz"),
    ("mieterAufwand", "Als Mieter eigene Ausgaben einklagen, die der Vermieter hätte tragen müssen oder die ihm nützen", "Der Anspruch ist verloren", "§ 1097 ABGB", "NOR12018826", "ABGB/BestandGebrauch"),
    ("vermieterSchaden", "Als Vermieter Schäden an der Wohnung einklagen", "Der Anspruch ist verloren", "§ 1111 ABGB", "NOR12018840", "ABGB/BestandGebrauch"),
    ("stmkBezug", "Geförderte Wohnung in der Steiermark beziehen und die bisherige binnen sechs Monaten danach aufgeben (bei wichtigen Gründen kann die Frist zum Beziehen verlängert werden)", "Kündigung des Förderungsdarlehens", "§ 13 Stmk WFG + § 2", "LST40014114 LST40034350", "StmkWFG/Kuendigung"),
    ("stmkHausstand", "Steiermark: Förderung zur Hausstandsgründung nach dem Erwerb der ersten gemeinsamen Wohnung beantragen", "Nur noch bei besonderem Härtefall", "§ 35 Stmk WFG", "LST40032910", "StmkWFG/Beguenstigte"),
    ("stmkWohnbelege", "Steiermark, Wohnunterstützung: die Wohnungskosten mit Zahlungsbelegen nachweisen (am besten gleich mit dem Ansuchen)", "Zu Unrecht Bezogenes über 10 Euro ist zurückzuzahlen", "§ 7 StWUG", "LST40035860", "StWUG/Wohnunterstuetzung"),
    ("mrgGemeinde", "Entscheidung der Schlichtungsstelle (Gemeinde) im Mietstreit: das Gericht anrufen", "Die Entscheidung der Gemeinde bleibt bestehen", "§ 40 MRG", "NOR12040790", "MRG/Verfahren"),
    ("mrgUntermiete", "Überhöhten Untermietzins geltend machen (befristet: mindestens bis sechs Monate nach Ende)", "Die Unwirksamkeit kann nicht mehr geltend gemacht werden", "§ 26 MRG", "NOR40008324", "MRG/AbrechnungUntermietzins"),
    ("mrgEintritt", "Hauptmieter gestorben, Sie sind eintrittsberechtigt und wollen nicht: dem Vermieter bekanntgeben", "Sie treten in den Mietvertrag ein und haften für den Mietzins", "§ 14 MRG", "NOR40080536", "MRG/Eintritt"),
    ("mrgVeraenderung", "Als Vermieter: eine angezeigte wesentliche Veränderung der Wohnung ablehnen", "Die Zustimmung gilt als erteilt", "§ 9 MRG", "NOR40026132", "MRG/VeraenderungErsatz"),
    ("ooeWasserAusnahme", "Oberösterreich: Ausnahme von der Anschlusspflicht an die Gemeinde-Wasserleitung beantragen (nur mit eigener Anlage, die schon beim Entstehen der Pflicht bestand; ohne Hinweis im Bescheid läuft die Frist nicht)", "Der Antrag ist verspätet",
     "§ 6 Oö. WVG", "LOO40016488", "OoeWVG/Ausnahmen"),
    ("heizNachzahlung", "Fehlbetrag aus der Heizkostenabrechnung nachzahlen", "Sie sind mit der Zahlung im Verzug", "§ 21 HeizKG", "NOR40234280", "HeizKG/Abrechnung"),
    ("heizEinwendungen", "Heizkostenabrechnung schriftlich und begründet beanstanden", "Die Abrechnung gilt als genehmigt", "§ 24 HeizKG", "NOR40234283", "HeizKG/Abrechnung"),
    ("wggKaufangebot", "Kaufangebot der gemeinnützigen Bauvereinigung für Ihre Wohnung schriftlich annehmen", "Sie werden auf dieses Angebot nicht Eigentumsbewerber", "§ 15e WGG", "NOR40216879", "WGG/Eigentum"),
    ("wggErsatz", "Genossenschaftswohnung: Ersatz Ihrer Aufwendungen mit Rechnungen anzeigen (sonstige Fälle: zwei Monate)", "Der Anspruch ist verloren", "§ 20 WGG", "NOR40244831", "WGG/Mietrecht"),
    ("bgldKlimaErstpruefung", "Burgenland: eine Klimaanlage oder Wärmepumpe ab 12 kW nach der Inbetriebnahme erstmals überprüfen lassen", "Die erste Überprüfung ist versäumt", "§ 39 Bgld. HKV 2019", "LBG40024018", "BgldHKV/Ueberpruefung"),
    ("kuendigungsanfechtung", "Kündigung anfechten", "Anfechtung nicht mehr möglich", "§ 105 ArbVG", "NOR40245727", "ArbVG/Kuendigungsverfahren"),
    ("krankenschutzNachJob", "Nach dem Ende Ihrer Pflichtversicherung noch krankenversichert sein, wenn Sie krank werden (nur wer sofort arbeitslos wird, vorher lange genug versichert war, nicht anders versichert ist und in Österreich bleibt; waren Sie beim Ausscheiden krank oder im Wochengeld, beginnt die Frist erst, wenn dieser Anspruch endet)", "Kein Schutz mehr aus diesem Grund", "§ 122 ASVG", "NOR40190883", "ASVG/Schutzfrist122"),
    ("krankenschutzNachVersicherung", "Nach dem Ende Ihrer Pflichtversicherung oder Mitversicherung noch Krankenbehandlung bekommen, wenn Sie krank werden (nur bei Krankheit und Zahnbehandlung, auch ohne Arbeitslosigkeit, höchstens 26 Wochen lang; nicht, wenn Sie einen anderen Anspruch bei einer Krankenkasse oder Krankenfürsorge haben, neu oder selbst versichert sind oder ins Ausland gehen)", "Kein Schutz mehr aus diesem Grund", "§ 122 ASVG", "NOR40190883", "ASVG/Schutzfrist122"),
    ("wochengeldNachJob", "Nach dem Ende Ihrer Pflichtversicherung noch Wochengeld bekommen: Der Versicherungsfall Mutterschaft (meist 8 Wochen vor der Geburt, bei Beschäftigungsverbot früher) muss in dieser Zeit beginnen (nur nach mindestens 13 Wochen oder drei Monaten Versicherung am Stück oder zwölf Monaten in den letzten 36; nicht nach einvernehmlicher Lösung, eigener Kündigung, unberechtigtem Austritt oder verschuldeter Entlassung, auch nicht, wenn Sie nach der Karenz aus einem dieser Gründe nicht zurückkommen; nicht bei neuer Versicherung außer Selbstversicherung oder im Ausland)", "Kein Schutz mehr aus diesem Grund", "§ 122 ASVG", "NOR40190883", "ASVG/Schutzfrist122"),
    ("noeAnfechtung", "Als Vertragsbediensteter im Land Niederösterreich die Kündigung oder Entlassung bei Gericht anfechten", "Die Kündigung oder Entlassung gilt, auch wenn sie fehlerhaft war", "§ 61 LVBG + § 63", "LNO40078206 LNO40058432", "NOeLVBG/Beendigung"),
    ("ooeAnfechtung", "Als Vertragsbediensteter im Land Oberösterreich Ansprüche aus der Beendigung bei Gericht geltend machen (Unwirksamkeit einer Entlassung: 1 Monat nach Dienstende)", "Die Ansprüche sind ausgeschlossen", "§ 51 Oö. LVBG", "LOO40022570", "OoeLVBG/Beendigung"),
    ("sbgAnfechtung", "Als Vertragsbediensteter im Land Salzburg die Kündigung bei Gericht anfechten (bis 30. Juni 2027, mit Personalvertretung)", "Anfechtung nicht mehr möglich", "§ 66 L-VBG", "LSB40026057", "SbgLVBG/Beendigung"),
    ("stmkDienstantritt", "Gemeindedienst Steiermark (ohne Städte mit eigenem Statut): einen versäumten Dienstantritt ausreichend rechtfertigen", "Der Dienstvertrag tritt außer Kraft", "§ 7 GVBG", "LST40027483", "StmkGVBG/Aufnahme"),
    ("stmkDienstpruefung", "Gemeindedienst Steiermark: eine nicht bestandene Dienstprüfung wiederholen (höchstens zweimal)", "Keine weitere Wiederholung", "§ 9b GVBG", "LST40027487", "StmkGVBG/Aufnahme"),
    ("stmkStrafregisterauskunft", "Gemeindedienst Steiermark: bei der Bewerbung eine aktuelle Strafregisterauskunft vorlegen (bei Arbeit mit Kindern auch eine Strafregisterbescheinigung dazu)", "Die Auskunft ist zu alt", "§ 2 GVBG", "LST40027476", "StmkGVBG/Aufnahme"),
    ("sbgGemVordienstMitteilen", "Gemeindedienst Salzburg (ohne Stadt Salzburg), bei der Aufnahme: Vordienstzeiten, die angerechnet werden sollen, mitteilen", "Ein späterer Antrag auf Anrechnung dieser Zeit ist unzulässig", "§ 76 Gem-VBG", "LSB40022084", "SbgGVBG/Vorrueckung"),
    ("sbgGemVordienstNachweis", "Gemeindedienst Salzburg (ohne Stadt Salzburg), bei der Aufnahme: Vordienstzeiten belegen", "Die Zeit ist nicht anrechenbar", "§ 76 Gem-VBG", "LSB40022084", "SbgGVBG/Vorrueckung"),
    ("sbgGemAnspruch", "Gemeindedienst Salzburg (ohne Stadt Salzburg): einen Anspruch auf Leistungen nach diesem Dienstrecht geltend machen", "Der Anspruch verjährt", "§ 87 Gem-VBG", "LSB40003655", "SbgGVBG/Bezug"),
    ("sbgGemKlage", "Gemeindedienst Salzburg (ohne Stadt Salzburg): nach schriftlichem Verlangen Klage einbringen, damit die Verjährung unterbrochen bleibt", "Die Unterbrechung der Verjährung gilt als nicht eingetreten", "§ 87 Gem-VBG", "LSB40003655", "SbgGVBG/Bezug"),
    ("noeVaterKarenzMeldung", "Als Vater im Landes- oder Gemeindedienst in Niederösterreich die Karenz zum frühestmöglichen Beginn melden (mit Beginn und Dauer)", "Kein Anspruch mehr sicher: Die Karenz kann noch gewährt werden, wenn keine zwingenden dienstlichen Gründe entgegenstehen", "§ 5 NÖ VKUG 2000", "LNO40057682", "NOeVKG/Karenzurlaub"),
    ("noeVaterKarenzSpaeter", "Als Vater im Landes- oder Gemeindedienst in Niederösterreich (Mutter ohne Karenzanspruch): eine spätere Karenz melden", "Kein Anspruch mehr sicher: Die Karenz kann noch gewährt werden, wenn keine zwingenden dienstlichen Gründe entgegenstehen", "§ 5 NÖ VKUG 2000", "LNO40057682", "NOeVKG/Karenzurlaub"),
    ("noeVaterKarenzNachMutter", "Als Vater im Landes- oder Gemeindedienst in Niederösterreich die Karenz im Anschluss an die Mutter melden (hat ihre Karenz nach dem Mutterschutz weniger als drei Monate gedauert: bis zum Ende des Mutterschutzes)", "Kein Anspruch mehr sicher: Die Karenz kann noch gewährt werden, wenn keine zwingenden dienstlichen Gründe entgegenstehen", "§ 6 NÖ VKUG 2000", "LNO40003190", "NOeVKG/Karenzurlaub"),
    ("sbgKinderzulageMeldung", "Salzburger Gemeindedienst: eine Tatsache zur Kinderzulage der Gemeinde melden", "Die Zulage gebührt erst ab dem nächsten Monatsersten nach der Meldung", "§ 74 Gem-VBG", "LSB40031466", "SbgGVBG/Zulagen"),
    ("buagTodesfall", "Tod eines Bauarbeiters: als Ehegatte, eingetragener Partner oder Kind das Geld von der Urlaubs- und Abfertigungskasse verlangen (schriftlich)", "Die Ansprüche fallen in die Verlassenschaft", "§ 3c BUAG", "NOR40232184", "BUAG/Todesfall"),
    ("buagAbgeltung", "Bauarbeit: Überbrückungsabgeltung beantragen, wenn Sie kein Überbrückungsgeld bezogen haben (es genügt der Antrag von Ihnen oder Ihrem Arbeitgeber; bei der Invaliditätspension müssen Sie selbst beantragen)", "Antrag nicht mehr möglich", "§ 13n BUAG", "NOR40232189", "BUAG/UeberbrueckungsAbgeltung"),
    ("buagWinterfeiertage", "Bauarbeit: Geld für die Winterfeiertage von der Kasse verlangen, wenn das Arbeitsverhältnis davor geendet hat", "Der Anspruch ist verfallen", "§ 13j BUAG", "NOR40153933", "BUAG/Winterfeiertage"),
    ("buagUeberbrueckung", "Bauarbeit: Überbrückungsgeld vor der Pension bei der Urlaubs- und Abfertigungskasse beantragen (mindestens so lange vorher)", "Der Antrag ist zu spät; welche Folge das hat, sagt das Gesetz nicht", "§ 13n BUAG", "NOR40232189", "BUAG/Ueberbrueckungsgeld"),
    ("urlaubVerjaehrt", "Urlaub verjährt", "Der Urlaub ist verjährt", "§ 4 UrlG", "NOR40137145", "UrlG/Verjaehrung"),
    ("kuendigungsentschaedigung", "Nach Entlassung oder Austritt Entschädigung einklagen", "Der Anspruch ist verloren", "§ 1162d ABGB", "NOR12018902", "ABGB/DienstvertragAufloesung"),
    ("teilzeitAnkuendigen", "Elternteilzeit ankündigen (Beginn mindestens drei Monate nach der Schutzfrist)", "Der gewünschte Beginn ist nicht gesichert", "§ 15j MSchG", "NOR40178140", "MSchG/Mutterschutz"),
    ("karenzAustritt", "Nach der Karenz wegen der Geburt vorzeitig austreten", "Das besondere Austrittsrecht ist weg", "§ 15r MSchG", "NOR40111599", "MSchG/KarenzErsatzAustritt15m"),
    ("karenzMelden", "Karenz als Mutter melden (Früh-, Mehrlings- oder Kaiserschnittgeburt: 12 Wochen)", "Karenz vielleicht nur noch mit Einverständnis des Arbeitgebers", "§ 15 MSchG", "NOR40255811", "MSchG/Meldungen"),
    ("karenzVerlaengern", "Karenz verlängern: dem Arbeitgeber bekannt geben (dauert die Karenz weniger als drei Monate: zwei Monate vorher)", "Kein Recht auf die Verlängerung", "§ 15 MSchG", "NOR40255811", "MSchG/Meldungen"),
    ("karenzNachAblehnung", "Als Beamtin an einer Bundesstelle, Landes- oder Klassenlehrerin nach rechtskräftiger Ablehnung der Elternteilzeit Karenz melden (nur, solange das Kind im Karenzalter ist)", "Die Karenz statt der Teilzeit ist nicht gesichert", "§ 23 MSchG", "NOR40274675", "MSchG/OeffentlicherDienst23"),
    ("papamonat", "Papamonat beim Arbeitgeber ankündigen", "Der Anspruch ist nicht gesichert", "§ 1a VKG", "NOR40216903", "VKG/Meldungen"),
    ("noeFruehkarenz", "Vertragsbedienstete im Land Niederösterreich (Altverträge): die Absicht zur Frühkarenz bekannt geben (Dauer und Beginn: 1 Woche vor Antritt)", "Das Gesetz nennt keine Folge", "§ 49 NÖ LVBG", "LNO40058412", "NOeLVBG/Sonderurlaub"),
    ("wiedereingliederungAntreten", "Die vereinbarte Wiedereingliederungsteilzeit nach langer Krankheit antreten", "Diese Wiedereingliederungsteilzeit ist nicht mehr möglich", "§ 13a AVRAG", "NOR40268857", "ASVG/Wiedereingliederung143d"),
    ("sbgWiedereingliederungAntreten", "Salzburger Landesdienst (Vertragsbedienstete): die vereinbarte Wiedereingliederungsteilzeit antreten (bis 30. Juni 2027)", "Diese Wiedereingliederungsteilzeit ist nicht mehr möglich", "§ 22b L-VBG", "LSB40023122", "SbgLVBG/Teilzeit"),
    ("abfertigungErklaerung", "Abfertigung neu: sagen, was mit dem Geld geschehen soll", "Das Geld bleibt veranlagt; bei Pension zahlt die Kasse selbst aus", "§ 17 BMSVG", "NOR40168637", "BMSVG/Abfertigung"),
    ("bvKasseBeitritt", "Als Arbeitgeber den Vertrag mit einer Vorsorgekasse abschließen", "Die Kasse wird zugewiesen", "§ 10 BMSVG", "NOR40094091", "BMSVG/KassenAuswahl9"),
    ("bvKasseAufforderung", "Als Arbeitgeber nach dem Schreiben der Krankenkasse den Vertrag mit einer Vorsorgekasse abschließen", "Die Kasse wird zugewiesen", "§ 27a BMSVG", "NOR40210214", "BMSVG/KassenZuweisung27a"),
    ("sicherheitsvertrauensperson", "Als Arbeitgeber eine neue Sicherheitsvertrauensperson bestellen, wenn die Zeit der bisherigen abläuft, sie vorher ausscheidet oder mehr als acht Wochen verhindert ist (außerhalb der Saison in Saisonbetrieben: 3 Monate)", "Strafe möglich, wenn mehr als 50 Leute beschäftigt sind", "§ 7 SVP-VO + § 6 + § 3", "NOR12111409 NOR12111408 NOR12111405", "ASchG/Mitsprache"),
    ("arbeitsunfallMelden", "Als Arbeitgeber einen Arbeitsunfall der Unfallversicherung melden (bei Tod oder mehr als drei Tagen Arbeitsunfähigkeit; eine Berufskrankheit ebenso, binnen fünf Tagen nach ihrem Beginn)", "Die Pflicht zur Meldung ist verletzt", "§ 363 ASVG", "NOR40264362", "ASchG/Arbeitnehmerpflichten"),
    ("sozialversicherungEinzahlen", "Als Arbeitgeber die Sozialversicherungsbeiträge einzahlen", "Verzugszinsen, außer die Zahlung kommt noch binnen drei Tagen nach den 15 Tagen", "§ 59 ASVG", "NOR40172551", "ASVG/Faelligkeit58"),
    ("sozialversicherungMahnung", "Offene Sozialversicherungsbeiträge nach der Mahnung der Kasse zahlen (per Post gilt sie am dritten Tag nach der Aufgabe als zugestellt)", "Die Kasse kann vollstrecken; es kommt ein Kostenersatz dazu", "§ 64 ASVG", "NOR40121000", "ASVG/Eintreibung64"),
    ("sozialversicherungZurueckfordern", "Zu viel bezahlte Sozialversicherungsbeiträge zurückfordern (ausgeschlossen kann es sein, wenn Sie in der Zeit eine Leistung aus der Versicherung bekommen haben)", "Die Beiträge können nicht mehr zurückgefordert werden", "§ 69 ASVG", "NOR40121001", "ASVG/Rueckforderung69"),
    ("ersthelferAuffrischung", "Als Arbeitgeber Ersthelfer zur Auffrischung schicken (acht Stunden; geteilt alle zwei Jahre vier Stunden)", "Der Betrieb hat vielleicht nicht mehr genug Ersthelfer", "§ 40 AStV", "NOR40109329", "ASchG/Arbeitsraeume"),
    ("arbeitsmittelPruefen", "Als Arbeitgeber Kran, Hebebühne, Ladebordwand, elektrisches Tor oder Stapler (ohne Prüfpflicht nach dem Kraftfahrgesetz) prüfen lassen (auf jeden Fall einmal in jedem Kalenderjahr; nach Umsturz, Überlastung oder größerer Reparatur vor der nächsten Benutzung)", "Ohne Prüfung darf niemand damit arbeiten; Strafe möglich",
     "§ 8 AM-VO", "NOR40116546", "ASchG/ArbeitsmittelPruefung"),
    ("elektrogeraetePruefen", "Als Arbeitgeber bewegliche Elektrogeräte mit Schutzleiter in der Arbeitsstätte prüfen lassen (außer sie hängen nur an besonders geschützten Steckdosen; bei Explosionsgefahr alle 3 Jahre oder jedes Jahr)", "Die Prüfpflicht ist verletzt",
     "§ 9 ESV 2012", "NOR40136098", "ASchG/ArbeitsmittelPruefung"),
    ("grenzwertKontrollmessung", "Als Arbeitgeber die Luft am Arbeitsplatz wieder messen lassen, wenn das letzte Ergebnis zwischen halbem und ganzem Grenzwert lag und die Luft nicht ohnehin laufend zu überwachen ist (auf jeden Fall einmal in jedem Kalenderjahr)", "Die Pflicht zur Kontrolle ist verletzt",
     "§ 29 GKV", "NOR40135105", "ASchG/Grenzwerte"),
    ("augenuntersuchungAnbieten", "Als Arbeitgeber Beschäftigten wieder eine Augenuntersuchung anbieten, wenn sie im Schnitt mehr als zwei Stunden am Stück oder mehr als drei Stunden am Tag am Bildschirm arbeiten (bei Beschwerden durch die Bildschirmarbeit schon früher)", "Die Pflicht zum Anbieten ist verletzt",
     "§ 11 BS-V", "NOR12115562", "ASchG/Bildschirmarbeit"),
    ("schutzausruestungUnterweisen", "Als Arbeitgeber Beschäftigte wieder in der Schutzausrüstung unterweisen (bei regelmäßiger Verwendung kann der Betrieb bis zu drei Jahre festlegen, außer für Bergung und Rettung bei Ausrüstung gegen Absturz, Ertrinken oder Versinken)", "Die Pflicht zur Unterweisung ist verletzt",
     "§ 7 PSA-V", "NOR40161920", "ASchG/Schutzausruestung"),
    ("pflichtuntersuchungWiederholen", "Als Arbeitgeber Beschäftigte wieder zur Pflichtuntersuchung schicken, etwa bei Arbeit mit Blei, Benzol oder Chrom VI (2 Jahre bei Schweißrauch, Quarz, Asbest, schwerem Atemschutz oder großer Hitze; 4 Wochen oder 3 Monate bei manchen Arbeiten mit Blei, Quecksilber oder Benzol; früher, wenn der Arzt oder das Arbeitsinspektorat es vorsieht; 10 % Überschreitung sind erlaubt, höchstens 30 Tage)", "Die Person darf damit nicht mehr arbeiten",
     "§ 49 ASchG + Anlage 1 VGÜ", "NOR12108946 NOR40274799", "ASchG/Gesundheitsuntersuchungen"),
    ("hoertestWiederholen", "Als Arbeitgeber Beschäftigte wieder zum Hörtest schicken, wenn der Lärm im Tagesschnitt über 85 Dezibel oder in Spitzen über 137 Dezibel liegt (auch wenn sie Gehörschutz tragen; höchstens 30 Tage Überschreitung sind erlaubt)", "Die Pflicht zum Hörtest ist verletzt",
     "§ 50 ASchG + Anlage 1 VGÜ", "NOR12108947 NOR40274799", "ASchG/Gesundheitsuntersuchungen"),
    ("absturzUebung", "Als Arbeitgeber wieder üben lassen, wie man Ausrüstung gegen Absturz, Ertrinken oder Versinken anlegt und wie man jemanden rettet (bei regelmäßiger Verwendung kann der Betrieb bis zu drei Jahre festlegen)", "Die Pflicht zur Übung ist verletzt",
     "§ 14 PSA-V", "NOR40161927", "ASchG/Schutzausruestung"),
    ("absturzAusruestungPruefen", "Als Arbeitgeber Gurte, Seile und andere Ausrüstung gegen Absturz von einer fachkundigen Person prüfen lassen (bei Bedarf früher)", "Ohne Prüfung darf niemand die Ausrüstung verwenden",
     "§ 14 PSA-V", "NOR40161927", "ASchG/Schutzausruestung"),
    ("begehungArbeitsstaette", "Als Arbeitgeber mit 11 bis 50 Beschäftigten in der Arbeitsstätte wieder eine Begehung durch Sicherheitsfachkraft und Arbeitsmediziner machen lassen (genau: einmal in jedem Kalenderjahr; bis 10 Beschäftigte einmal in zwei, nur mit Büroplätzen einmal in drei Kalenderjahren)", "Die Pflicht zur Begehung ist verletzt",
     "§ 77a ASchG", "NOR40245746", "ASchG/Praeventivdienste"),
    ("unternehmermodellWeiterbildung", "Als Arbeitgeber, der mit einem Kurs selbst die Aufgaben der Sicherheitsfachkraft übernimmt, eine Weiterbildung mit mindestens 14 Einheiten machen", "Der Betrieb braucht wieder eine Sicherheitsfachkraft oder das Präventionszentrum",
     "§ 78b ASchG", "NOR12116698", "ASchG/Betreuungswahl"),
    ("stellungnahmePraeventivfachkraft", "Als Arbeitgeber dem Arbeitsinspektorat antworten, wenn es beanstandet, dass Sicherheitsfachkraft oder Arbeitsmediziner ihre Aufgaben nicht erfüllen (mit Arbeitsschutzausschuss stattdessen diesen sofort einberufen)", "Die Pflicht zur Stellungnahme ist verletzt",
     "§ 87 ASchG", "NOR12108984", "ASchG/Praeventivpflichten"),
    ("arbeitsstaetteEroeffnen", "Eine nach dem Arbeitnehmerschutz bewilligte Arbeitsstätte in Betrieb nehmen, etwa eine Krankenanstalt (die Behörde kann auf Antrag auf 7 Jahre verlängern)", "Die Bewilligung erlischt",
     "§ 92 ASchG", "NOR12113635", "ASchG/Arbeitsstaettenbewilligung"),
    ("arbeitsstaetteWiederEroeffnen", "Eine nach dem Arbeitnehmerschutz bewilligte Arbeitsstätte nach einer Unterbrechung wieder in Betrieb nehmen, etwa eine Krankenanstalt (ob eine Verlängerung auf 7 Jahre auch hier möglich ist, ist nicht sicher)", "Die Bewilligung erlischt",
     "§ 92 ASchG", "NOR12113635", "ASchG/Arbeitsstaettenbewilligung"),
    ("abfertigungTod", "Als Ehegatte, eingetragener Partner oder Kind mit Familienbeihilfe die Abfertigung oder das Geld aus der Selbständigenvorsorge verlangen (schriftlich)", "Meldet sich niemand, fällt es in die Verlassenschaft; sonst nur noch Forderung gegen die, die bekommen haben", "§ 14 BMSVG + § 55", "NOR40270655 NOR40227697", "BMSVG/AuszahlungFaellig15"),
    ("selbstKasseWaehlen", "Als Selbständiger mit GSVG-Krankenversicherung ohne Vorsorgekasse für Mitarbeiter eine Vorsorgekasse wählen", "Die Kasse wird zugewiesen", "§ 53 BMSVG", "NOR40263094", "BMSVG/Selbstaendigenvorsorge49"),
    ("selbstBeitragWeiter", "Trotz Eigenpension weiter in die Selbständigenvorsorge einzahlen: schriftlich erklären", "Die Beiträge enden mit dem Tag vor der Pension", "§ 52 BMSVG", "NOR40210216", "BMSVG/Selbstaendigenvorsorge49"),
    ("selbstFreiwillig", "Als Freiberufler oder Bauer freiwillig in die Selbständigenvorsorge eintreten", "Danach kann man sich nicht mehr verpflichten", "§ 64 BMSVG", "NOR40210220", "BMSVG/Selbstaendigenvorsorge49"),
    ("selbstErklaerung", "Selbständigenvorsorge: nach Ruhen oder Ende der Tätigkeit sagen, was mit dem Geld geschehen soll", "Das Geld bleibt veranlagt", "§ 58 BMSVG", "NOR40094139", "BMSVG/SelbstaendigenAuszahlung55"),
    ("avragWiderspruch", "Betriebsübergang ohne Kollektivvertragsschutz oder Pensionszusage: dem Übergang widersprechen", "Das Arbeitsverhältnis geht auf den Erwerber über", "§ 3 AVRAG", "NOR40118123", "AVRAG/Betriebsuebergang"),
    ("glbgBewerbung", "Bei Bewerbung oder Beförderung diskriminiert: Anspruch bei Gericht geltend machen (Geschlecht)", "Der Anspruch geht verloren", "§ 15 GlBG", "NOR40151377", "GlBG/Fristen"),
    ("landesBewerbung", "Beim Land, bei einer Gemeinde oder einem Gemeindeverband in Burgenland, Kärnten oder Tirol wegen Diskriminierung nicht aufgenommen: Schadenersatz bei Gericht geltend machen (ein Schlichtungs- oder Kommissionsverfahren hemmt die Frist)", "Der Anspruch geht verloren",
     "§ 32 Bgld. GADG + § 32 K-LGlBG 2022 + § 23 Tir. GlBG", "LBG40029682 LKT40015905 LTI40056127", "BgldGlBG/Entschaedigung KtnLGlBG/Entschaedigung TirGlBG/Entschaedigung"),
    ("landesKuendigung", "Beim Land, bei einer Gemeinde oder einem Gemeindeverband in Burgenland, Kärnten oder Tirol wegen Diskriminierung gekündigt: Kündigung bei Gericht anfechten (in Kärnten bei befristetem Dienstverhältnis ab dessen Ende durch Zeitablauf; ein Schlichtungs- oder Kommissionsverfahren hemmt die Frist)", "Die Kündigung kann nicht mehr angefochten werden",
     "§ 32 Bgld. GADG + § 32 K-LGlBG 2022 + § 23 Tir. GlBG", "LBG40029682 LKT40015905 LTI40056127", "BgldGlBG/Entschaedigung KtnLGlBG/Entschaedigung TirGlBG/Entschaedigung"),
    ("vbgKuendigung", "Im Vorarlberger Landes- oder Gemeindedienst wegen Diskriminierung gekündigt: die Unwirksamkeit bei Gericht geltend machen", "Die Kündigung kann nicht mehr bekämpft werden",
     "§ 9 Vbg. ADG", "LVB40043476", "VbgADG/Entschaedigung"),
    ("vbgDiskriminierung", "In Vorarlberg nach dem Landes-Antidiskriminierungsgesetz benachteiligt oder belästigt: Schadenersatz verlangen (eine Prüfung durch die Antidiskriminierungsstelle hemmt die Frist höchstens sechs Monate)", "Der Anspruch geht verloren",
     "§ 7 Vbg. ADG", "LVB40043474", "VbgADG/Entschaedigung"),
    ("glbgSexBelaestigung", "Sexuelle Belästigung: Ansprüche bei Gericht geltend machen", "Der Anspruch geht verloren", "§ 15 GlBG", "NOR40151377", "GlBG/Fristen"),
    ("glbgBelaestigung", "Belästigung wegen des Geschlechts: Ansprüche bei Gericht geltend machen", "Der Anspruch geht verloren", "§ 15 GlBG", "NOR40151377", "GlBG/Fristen"),
    ("glbgKuendigung", "Kündigung oder Entlassung wegen des Geschlechts (nach § 12 Abs 7 GlBG): bei Gericht anfechten", "Die Kündigung kann nicht mehr angefochten werden", "§ 15 GlBG", "NOR40151377", "GlBG/Fristen"),
    ("sbgPflegekarenzAntrag", "Salzburger Landesdienst (Vertragsbedienstete): Pflegekarenz von mehr als drei Monaten für ein Kind mit Behinderung oder Angehörige ab Pflegestufe 3 beantragen (bis 30. Juni 2027)", "Das Gesetz nennt keine Folge; ob der gewünschte Beginn bleibt, ist offen", "§ 38 L-VBG", "LSB40020227", "SbgLVBG/Karenz"),
    ("ooeKarenzurlaubPflegeAntrag", "Oberösterreichischer Landesdienst (Vertragsbedienstete): Karenzurlaub zur Pflege eines behinderten Kindes oder naher Angehöriger ab Pflegestufe 3 beantragen", "Das Gesetz nennt keine Folge; ob der gewünschte Beginn bleibt, ist offen", "§ 49 Oö. LVBG", "LOO40011662", "OoeLVBG/KarenzurlaubPflege"),
    ("ooeFreijahrAntrag", "Oberösterreichischer Landesdienst (Vertragsbedienstete): eine Freistellung gegen gekürzte Bezüge (Freijahr) ansuchen", "Das Gesetz nennt keine Folge; ob der gewünschte Beginn bleibt, ist offen", "§ 25b Oö. LVBG", "LOO40015967", "OoeLVBG/Freijahr"),
    ("alvgBescheidEinstellung", "Arbeitslosengeld eingestellt oder neu bemessen: einen Bescheid darüber verlangen", "Das Recht auf den Bescheid ist weg", "§ 24 AlVG", "NOR40191789", "AlVG/Rueckforderung"),
    ("alvgBescheidAnspruch", "Mit dem zuerkannten Arbeitslosengeld oder der Notstandshilfe nicht einverstanden: Bescheid verlangen", "Die Mitteilung steht endgültig fest (entschiedene Sache)", "§ 47 AlVG", "NOR40251684", "AlVG/ZustaendigkeitAntragVerfahren"),
    ("alvgMeldung", "Während des Bezugs: neue Wohnung oder andere wichtige Änderung beim AMS melden (Arbeit sofort)", "Zu viel Bezogenes muss zurückgezahlt werden (§ 25 AlVG)", "§ 50 AlVG", "NOR40149273", "AlVG/KontrollmeldungAuszahlung"),
    ("alvgSteuerbescheid", "Bezug neben selbständiger Arbeit: den Steuerbescheid dieses Jahres dem AMS vorlegen", "Die Bestimmung nennt keine eigene Folge", "§ 36c AlVG", "NOR40235906", "AlVG/NotstandshilfeEinkommen"),
    ("alvgUmschulungsgeld", "Umschulungsgeld beim AMS geltend machen", "Das Geld gibt es erst ab der Geltendmachung", "§ 39b AlVG", "NOR40280224", "AlVG/UebergangsgeldUmschulungsgeld"),
    ("alvgPensionsvorschuss", "Vorschuss auf die Alterspension beim AMS beantragen, damit er ab dem Stichtag gebührt", "Der Vorschuss gilt nicht rückwirkend", "§ 23 AlVG", "NOR40210700", "AlVG/Pensionsleistungen"),
    ("kbggWahl", "Kinderbetreuungsgeld: die gewählte Art (Konto oder einkommensabhängig) einmal ändern", "Die Wahl bleibt und bindet auch den anderen Elternteil", "§ 26a KBGG", "NOR40182294", "KBGG/WahlLeistungsart"),
    ("kbggDauer", "Kinderbetreuungsgeld: die Bezugsdauer einmal ändern", "Die Änderung ist nicht mehr möglich", "§ 5a KBGG", "NOR40182278", "KBGG/Kinderbetreuungsgeld"),
    ("kbggMeldung", "Während des Bezugs von Kinderbetreuungsgeld: wichtige Änderungen der Krankenkasse melden", "Zu viel Bezogenes kann zurückgefordert werden (§ 31 KBGG)", "§ 29 KBGG", "NOR40021480", "KBGG/MitteilungBerichtigungRueckforderung"),
    ("bpggMeldung", "Pflegegeld: Änderungen melden, die es kürzen, ruhen oder wegfallen lassen", "Zu viel Bezogenes muss ersetzt werden (§ 11 BPGG)", "§ 10 BPGG", "NOR40205187", "BPGG/AnrechnungRuhenRueckforderung"),
    ("bpggRuhen", "Pflegegeld ruhte oder wurde angerechnet: einen Bescheid darüber beantragen", "Es wird kein Bescheid erlassen", "§ 12 BPGG", "NOR40277591", "BPGG/AnrechnungRuhenRueckforderung"),
    ("bpggNachlass", "Nach dem Tod der gepflegten Person: offenes Pflegegeld beantragen oder das Verfahren fortsetzen", "Das Geld fällt in den Nachlass; das Verfahren steht dann der Verlassenschaft oder den Erben offen", "§ 19 BPGG", "NOR12107014", "BPGG/AnspruchsuebergangNachlass"),
    ("bpggKarenzgeld", "Pflegekarenzgeld beantragen", "Geld erst ab dem Antrag; nach dem Ende der Maßnahme wird er zurückgewiesen", "§ 21d BPGG", "NOR40254038", "BPGG/Pflegekarenzgeld"),
    ("bpggBescheid", "Mitteilung über das Pflegekarenzgeld: einen Bescheid verlangen", "Das Recht auf den Bescheid ist weg", "§ 21d BPGG", "NOR40254038", "BPGG/Pflegekarenzgeld"),
    ("studMeldung", "Studienbeihilfe: alles melden, was den Anspruch mindert, ruhen oder erlöschen lässt", "Zu Unrecht Bezogenes ist zurückzuzahlen (§ 51 StudFG)", "§ 48 StudFG", "NOR40244308", "StudFG/Meldung"),
    ("studAusland", "Beihilfe für ein Auslandsstudium beantragen", "Der Antrag ist zu spät", "§ 55 StudFG", "NOR40244289", ""),
    ("sbgTageselternBeginn", "Als Tagesmutter oder Tagesvater in Salzburg in den genehmigten Räumen mit der Betreuung beginnen oder wieder beginnen (die Genehmigung zur Betreuung selbst erlischt erst nach 5 Jahren)", "Die Genehmigung der Räume erlischt",
     "§ 38c S. KBBG", "LSB40030238", "SbgKBBG/Tageseltern"),
    ("ktnPflegekindAntrag", "Kärnten: Ein Kind unter 14 Jahren wurde dringend und ohne Bewilligung vorläufig als Pflegekind übernommen: ehestmöglich die Pflegebewilligung beantragen", "Die Behörde muss Maßnahmen treffen, bei Gefahr in Verzug das Kind anderswo unterbringen", "§ 29 K-KJHG", "LKT40008915", "KKJHG/Pflege"),
    ("ktnFerienlagerAnzeige", "Kärnten: ein Ferienlager oder Jugenderholungsheim anzeigen (nicht Schulbehörden und nach § 15 K-KJHG geeignete Träger)", "Betrieb ohne Anzeige ist strafbar, mit bis zu 7500 Euro (§ 66 K-KJHG), wenn kein anderes Gesetz strenger straft", "§ 38 K-KJHG", "LKT40011306", "KKJHG/Einrichtungen"),
    ("pflichtteil", "Pflichtteil einklagen", "Der Anspruch ist verjährt", "§ 1487a ABGB", "NOR40173068", "ABGB/VerjaehrungKurzeFristen"),
    ("scheidungVerschulden", "Scheidung wegen Verschuldens", "Dieser Scheidungsgrund zählt nicht mehr", "§ 57 EheG", "NOR40013413", "EheG/Scheidung"),
    ("anfechtungIrrtum", "Vertrag wegen Irrtums anfechten", "Das Recht ist verjährt", "§ 1487 ABGB", "NOR40173066", "ABGB/VerjaehrungKlage"),
    ("rekursAusserstreit", "Rekurs in Familien-, Erb- und anderen Außerstreitsachen (Regelfall)", "Der Rekurs ist verspätet", "§ 46 AußStrG", "NOR40124991", "AussStrG/Rekurs"),
    ("aufteilung", "Nach der Scheidung Vermögen und Ersparnisse aufteilen (Vereinbarung oder Antrag bei Gericht)", "Der Anspruch ist weg", "§ 95 EheG", "NOR12024836", "EheG/Aufteilung"),
    ("kjhtMassnahme", "Als Elternteil oder Kind eine sofort getroffene Maßnahme der Jugendhilfe (etwa eine Unterbringung) bei Gericht prüfen lassen", "Der Antrag ist verspätet", "§ 107a AußStrG", "NOR40192599", "AussStrG/VorlaeufigeMassnahmenKjht"),
    ("kjhtMassnahmeBeendet", "Nach dem Ende einer solchen Maßnahme bei Gericht feststellen lassen, dass sie unzulässig war", "Der Antrag ist verspätet", "§ 107a AußStrG", "NOR40192599", "AussStrG/VorlaeufigeMassnahmenKjht"),
    ("betretungsverbot", "Nach einem Betretungsverbot länger geschützt bleiben: einstweilige Verfügung so früh beantragen, dass das Gericht die Polizei noch rechtzeitig verständigt", "Das Verbot endet", "§ 38a SPG", "NOR40235793", "SPG/Betretungsverbot"),
    ("beihilfeRueckwirkend", "Familienbeihilfe rückwirkend beantragen: So weit zurück zahlt das Finanzamt", "Ältere Monate sind verloren", "§ 10 FLAG", "NOR40169865", "FLAG/Familienbeihilfe"),
    ("beihilfeMelden", "Dem Finanzamt melden, wenn die Familienbeihilfe wegfallen kann oder sich Name oder Anschrift ändert", "Zu viel Bezahltes zurückzahlen; bei Vorsatz oder grober Fahrlässigkeit auch eine Strafe", "§ 25 FLAG", "NOR40217811", "FLAG/Rueckforderung"),
    ("bbpgVersorgungAntrag", "Als Kind oder früherer Ehegatte eines verstorbenen ÖBB-Beamten die Versorgung beantragen", "Die Versorgung gibt es erst ab dem Antrag, nicht ab dem Tod", "§ 16 BB-PG + § 18", "NOR40235236 NOR40160121", "BBPG/Waisen BBPG/Hinterbliebene"),
    ("bbpgErhoehungAntrag", "Als Witwe oder Witwer eines ÖBB-Beamten die Erhöhung beantragen, wenn die Voraussetzungen erst später erfüllt sind", "Die Erhöhung gibt es erst ab dem Monat des Antrags", "§ 14b BB-PG", "NOR40104575", "BBPG/Witwen"),
    ("abgbNichtabstammung", "Feststellen lassen, dass das Kind nicht vom Ehemann der Mutter abstammt", "Der Antrag ist nicht mehr möglich", "§ 153 ABGB", "NOR40192982", "ABGB/AbstammungNichtabstammung"),
    ("abgbObsorgeWiderruf", "Gemeinsame Obsorge beim Standesamt ohne Begründung widerrufen", "Die gemeinsame Obsorge bleibt", "§ 177 ABGB", "NOR40146789", "ABGB/Obsorge"),
    ("eheAufhebung", "Ehe wegen Irrtums, Täuschung oder Drohung aufheben lassen (Klage)", "Die Ehe kann nicht mehr aufgehoben werden", "§ 40 EheG", "NOR40270607", "EheG/Aufhebung"),
    ("epgAufteilung", "Eingetragene Partnerschaft aufgelöst: Aufteilung anerkennen lassen oder gerichtlich geltend machen", "Der Anspruch erlischt", "§ 38 EPG", "NOR40112739", "EPG/Aufteilung"),
    ("meldeAnmeldung", "Neue Wohnung: bei der Meldebehörde anmelden", "Geldstrafe bis 726 Euro, im Wiederholungsfall 2 180 Euro (§ 22 MeldeG)", "§ 3 MeldeG", "NOR40257117", "MeldeG/Meldepflicht"),
    ("meldeAbmeldung", "Wohnung aufgeben: abmelden", "Geldstrafe bis 726 Euro, im Wiederholungsfall 2 180 Euro (§ 22 MeldeG)", "§ 4 MeldeG", "NOR40257118", "MeldeG/Meldepflicht"),
    ("meldeUmmeldung", "Hauptwohnsitz wird weiterer Wohnsitz oder umgekehrt: ummelden", "§ 22 MeldeG nennt dafür keine eigene Strafe", "§ 11 MeldeG", "NOR40257120", "MeldeG/Meldepflicht"),
    ("nagAnmeldung", "EWR-Bürger, die länger als drei Monate bleiben: den Aufenthalt der Behörde anzeigen", "Geldstrafe 50 bis 250 Euro (§ 77 NAG)", "§ 53 NAG", "NOR40149045", "FPG/Aufenthalt"),
    ("nagAufenthaltskarte", "Angehörige von EWR-Bürgern aus Drittstaaten: Aufenthaltskarte beantragen", "Geldstrafe 50 bis 250 Euro (§ 77 NAG)", "§ 54 NAG", "NOR40198415", ""),
    ("nagBehebung", "Bewilligten Aufenthaltstitel bei der Behörde abholen", "Das Verfahren wird eingestellt", "§ 23 NAG", "NOR40198397", ""),
    ("nagVerspaetet", "Aufenthaltstitel wegen eines unvorhergesehenen Hindernisses nicht rechtzeitig verlängert: Antrag nachholen", "Der Antrag gilt nicht als Verlängerungsantrag", "§ 24 NAG", "NOR40277983", "NAG/Titel"),
    ("stbgAnzeige", "Von Behörden jahrelang fälschlich als Österreicher behandelt: die Staatsbürgerschaft durch Anzeige erwerben", "Der Erwerb durch Anzeige ist nicht mehr möglich", "§ 57 StbG", "NOR40154285", ""),
    ("schadenersatz", "Schadenersatz", "Der Anspruch ist verjährt", "§ 1489 ABGB", "NOR12019236", "ABGB/VerjaehrungSchadenersatz"),
    ("rhpgVerjaehrung", "Schadenersatz nach dem Reichshaftpflichtgesetz verlangen (vor allem Schäden durch Strom- und Gasleitungen und -anlagen)", "Der Anspruch ist verjährt", "§ 8 RHPG", "NOR12039769", "RHPG/Haftung"),
    ("orghAufrechnung", "Organhaftpflicht: der Aufrechnung eines Ersatzanspruchs Ihres Rechtsträgers mit Geld, das Ihnen als Organ zusteht, widersprechen (nicht bei rechtskräftiger Gerichtsentscheidung)", "Der Widerspruch ist zu spät; er verhindert die Aufrechnung nicht mehr", "§ 6 OrgHG", "NOR12006799", "OrgHG/Haftung"),
    ("vbgBauschaden", "Entschädigung verlangen, wenn Ihr Grundstück in Vorarlberg nach einem Straßenbau nicht mehr zweckmäßig zu bewirtschaften ist; ohne Einigung danach die Festsetzung beantragen", "Der Anspruch ist verloren", "§ 38 Straßengesetz", "LVB40009719", "VbgStrG/Pflichten"),
    ("bgldKatastrophe", "Im Burgenland nach einem Katastropheneinsatz Entschädigung schriftlich beim Land anmelden (etwa für überlassene Fahrzeuge oder Gesundheitsschäden beim Hilfseinsatz)", "Der Anspruch ist verloren",
     "§ 29 Bgld. KHG", "LBG40015886", "BgldKHG/Entschaedigung"),
    ("vbgKatastrophe", "In Vorarlberg Entschädigung für eine angeforderte Dienst- oder Sachleistung bei einer Katastrophe verlangen", "Der Anspruch ist verloren",
     "§ 25 Vbg. KHG", "LVB40003753", "VbgKHG/Entschaedigung"),
    ("tirKatastrophe", "In Tirol Vergütung nach einem Katastropheneinsatz beantragen (etwa für Verdienstentgang oder Schäden durch Anordnungen)", "Der Anspruch ist verloren",
     "§ 26 Tir. KKMG", "LTI40052607", "TirKKMG/Verguetung"),
    ("sbgVorarbeitenSchaden", "Salzburg: Ersatz für Schäden durch Vorarbeiten zu einer Straße bei der Bezirksverwaltungsbehörde verlangen", "Vor der Bezirksverwaltungsbehörde kann der Ersatz nicht mehr verlangt werden", "§ 16 Sbg. Landesstraßengesetz", "LSB12002278", "SbgStrG/Enteignung"),
    ("sbgVorarbeitenGericht", "Salzburg: die Höhe der Entschädigung für solche Schäden beim Gericht überprüfen lassen", "Die Höhe aus dem Bescheid kann nicht mehr beim Gericht bekämpft werden", "§ 16 Sbg. Landesstraßengesetz", "LSB12002278", "SbgStrG/Enteignung"),
    ("noeWiederherstellung", "Niederösterreich: wenn Ihr Recht (etwa Wege- oder Nutzungsrecht) durch eine Enteignung erloschen ist und das Grundstück zurückübereignet werden soll: Wiederherstellung beantragen", "Das Recht wird im Rückübereignungsbescheid nicht mehr zuerkannt", "§ 11a NÖ Straßengesetz", "LNO40007538", "NOeStrG/Wiederherstellung"),
    ("tirRueckuebereignung", "Tirol: für eine Straße enteignetes Grundstück zurückverlangen, wenn das Vorhaben nicht oder nur kleiner ausgeführt wird", "Der Antrag auf Rückübereignung ist nicht mehr möglich", "§ 73 Tir. Straßengesetz", "LTI40036982", "TirStrG/Enteignung"),
    ("bgldRettungEntschaedigung", "Burgenland: Die Rettung hat bei einem Einsatz Ihr Grundstück oder Ihre Sachen gebraucht: Entschädigung oder Schadenersatz schriftlich verlangen (sicher gelten die vier Wochen beim örtlichen Rettungsdienst, gegenüber der Gemeinde; beim überörtlichen Dienst ist es das Land, und die Frist ist dort offen)", "Beim örtlichen Dienst ist der Anspruch verloren", "§ 16 Bgld. Rettungsgesetz", "LBG40026285", "BgldRDG/Pflichten"),
    ("rechnungen", "Rechnungen für Waren und Leistungen eines Betriebs", "Der Anspruch ist verjährt", "§ 1486 ABGB", "NOR40108842", "ABGB/VerjaehrungKlage"),
    ("allgemeineVerjaehrung", "Andere Forderungen, wenn Gesetz oder Vertrag nichts Kürzeres bestimmt", "Das Recht ist verjährt", "§ 1478 ABGB", "NOR12019224", "ABGB/VerjaehrungKlage"),
    ("vogAntrag", "Verbrechensopfer: Hilfeleistungen beantragen", "Die meisten Leistungen gibt es erst ab dem Monat nach dem Antrag", "§ 10 VOG", "NOR40218028", "VOG/Antrag"),
    ("stmkPatientenfonds", "Steiermark: Entschädigung aus dem Patientenentschädigungsfonds beantragen, wenn nach einer Behandlung die Haftung nicht eindeutig ist oder eine seltene, schwere Komplikation ohne Haftung eingetreten ist (nach einer deswegen abweisenden Entscheidung auch noch 6 Monate nach Rechtskraft)", "Der Antrag ist verspätet",
     "§ 5 PatEntschG Stmk", "LST40020016", "StmkPatEG/Entschaedigung"),
    ("sbgPatientenfonds", "Salzburg: Entschädigung aus dem Patientenentschädigungsfonds verlangen (die Zeit eines Zivilprozesses zählt nicht mit; während des Prozesses ist kein Antrag möglich)", "Der Antrag ist nicht mehr möglich",
     "§ 3 Sbg. PEG", "LSB40018539", "SbgPatEG/Entschaedigung"),
    ("jahresabschlussAufstellen", "Jahresabschluss aufstellen und dem Aufsichtsrat vorlegen (falls es einen gibt)", "Zwangsstrafen gegen Geschäftsführung und Gesellschaft", "§ 222 UGB + § 284", "NOR40275560 NOR40276908", "UGB/JahresabschlussGliederung"),
    ("jahresabschlussVersammlung", "Jahresversammlung: über Gewinn und Entlastung beschließen, bei der GmbH auch den Abschluss feststellen", "AG: Zwangsstrafen gegen den Vorstand. GmbH: Spätere Beschlüsse gelten trotzdem; die Geschäftsführung kann haften", "§ 35 GmbHG + § 104 AktG + § 258", "NOR12038609 NOR40275540 NOR40216760", "GmbHG/Generalversammlung34"),
    ("jahresabschlussEinreichen", "Abschluss beim Firmenbuch einreichen", "Zwangsstrafen gegen Geschäftsführung und Gesellschaft, immer wieder", "§ 277 UGB + § 283", "NOR40275593 NOR40275584", "UGB/OffenlegungJahresabschluss"),
    ("ugbEinspruch", "Zwangsstrafverfügung wegen verspäteter Offenlegung: Einspruch mit Begründung", "Die Strafe wird rechtskräftig; Wiedereinsetzung", "§ 283 UGB", "NOR40275584", "UGB/UeberwachungUebermittlungspflicht"),
    ("gmbhAnfechtung", "Als GmbH-Gesellschafter einen Beschluss anfechten", "Der Beschluss gilt", "§ 41 GmbHG", "NOR12038611", "GmbHG/Beschlussanfechtung41"),
]
RIS = "https://www.ris.bka.gv.at/Dokumente/Bundesnormen/"


def ris(text: str, nor: str) -> str:
    return f"[{text}]({RIS}{nor}/{nor}.html)"


# Die Tabelle „In der COVID-Zeit galt länger“: Kopf und jede Zeile zeichengenau (auch die volle RIS-Adresse).
COVID_KOPF = "| Bilanzstichtag | aufstellen bis | einreichen bis | Bestimmung |"
MODELL = "[Modell](AustrianLawLean/UGB/JahresabschlussPandemie.lean)"


def wert(name: str) -> int:
    """Die Dauern der COVID-Tabelle stehen als benannte Werte im Modul, gebunden in `jahresabschluss_covid_dauer`."""
    return int(re.search(rf"^def {name} : Nat := (\d+)$", MODUL, re.M).group(1))


def monate_von(zeile: str) -> int:
    return int(re.search(rf"\| \.{zeile} => \.monate (\d+)", MODUL).group(1))


OFFEN_M, AUF_M, HEMM_T = wert("covidOffenlegungMonate"), wert("covidAufstellungMonate"), wert("covidHemmungTage")
UEBLICH_AUF, UEBLICH_EIN = monate_von("jahresabschlussAufstellen"), monate_von("jahresabschlussEinreichen")
SOLL_COVID = [
    f"| 22. Juni 2019 bis 13. Oktober 2019 | wie üblich, {UEBLICH_AUF} Monate | {UEBLICH_EIN} Monate und {HEMM_T} Tage | {ris('§ 2 1. COVID-19-JuBG', 'NOR40221458')} · {MODELL} |",
    f"| 14. Oktober 2019 bis 30. Juni 2022 | {AUF_M} Monate, wenn es wegen der Pandemie nicht früher ging | {OFFEN_M} Monate | {ris('§ 3a COVID-19-GesG', 'NOR40222715')}, {ris('§ 4', 'NOR40249085')} · {MODELL} |",
    f"| 1. Juli 2022 bis 30. Oktober 2022 | 31. März 2023, wenn es wegen der Pandemie nicht früher ging | 30. Juni 2023 | {ris('§ 4 COVID-19-GesG', 'NOR40249085')} · {MODELL} |",
]
JAHR_KOPF = "| Geschäftsjahr bis 31. Dezember | aufstellen bis | wegen der Pandemie spätestens | einreichen bis |"
KOPF = "| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |"
# Die Tabelle zur Steuererklärung: Kopf und jede Zeile zeichengenau; ihre Daten stehen als `tagNr` im Modul `BAO/Erklaerung133.lean`.
ERKLAERUNG_KOPF = '| Steuererklärung | Bis wann | Beispiel | Freie Tage | Versäumt? | Paragraph und Modell |'
MODELL_ERKLAERUNG = '[Modell](AustrianLawLean/BAO/Erklaerung133.lean)'
SOLL_ERKLAERUNG = [
    '| Einkommen-, Körperschaft-, Umsatzsteuer, Feststellung | bis Ende Juni über FinanzOnline; Papier nur bei Unzumutbarkeit, dann Ende April, jeweils im Folgejahr | für 2026: Mittwoch, 30. Juni 2027 (Papier: Freitag, 30. April 2027) | nächster Werktag | Verspätungszuschlag bis 10 % möglich, unter 50 Euro keiner | [§ 134 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263545/NOR40263545.html), [§ 135](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40043933/NOR40043933.html) · [Modell](AustrianLawLean/BAO/Erklaerung133.lean) |',
    '| Dasselbe mit Steuerberatung in der Quote | 31. März des zweitfolgenden Jahres, bei Verlängerung 30. Juni; betriebliche Feststellung früher | für 2025: Mittwoch, 31. März 2027 | nächster Werktag | Abberufung | [§ 134a BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258397/NOR40258397.html), [Quotenregelungsverordnung](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40262391/NOR40262391.html) · [Modell](AustrianLawLean/BAO/Erklaerung133.lean) |',
    '| Umsatzsteuer-Voranmeldung samt Zahlung (wenn Sie eine abgeben müssen) | bis zum 15. des zweitfolgenden Monats | für Jänner 2027: Montag, 15. März 2027 | nächster Werktag, auch nach dem 24.12. | Säumniszuschlag | [§ 21 UStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273701/NOR40273701.html), [§ 210 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40013957/NOR40013957.html) · [Modell](AustrianLawLean/UStG/Veranlagung.lean) |',
    '| NÖ: Wettunternehmen: Abrechnung der Wettterminalabgabe vorlegen und die Abgabe zahlen | bis zum 15. des zweitfolgenden Monats, jeden Monat | für März 2027: Dienstag, 18. Mai 2027 | nächster Werktag (Lesart: § 108 BAO) | Säumniszuschlag möglich (Lesart: § 217 BAO) | [§ 23 NÖ Wettgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40049328/LNO40049328.html) · [Modell](AustrianLawLean/NOeWettG/Wettterminalabgabe.lean) |',
]
# Absätze nach der COVID-Tabelle, deren Daten in einem Satz des Moduls stehen müssen.
DATEN_SAETZE = {"* **Kuranstalt in Kärnten": ("kuranstalt_altbewilligung_2030", set()),
                "* **Vorarlberg, Dauerstandplätze:**": ("campingplatz_dauerstandplaetze_vbg", set()),
                "* **Jahresversammlung:**": ("jahresabschluss_covid_versammlung", set()),
                "* **1. bis 30. Oktober 2022:**": ("jahresabschluss_covid_tabelle", set())}
# Zahlen, Einheiten und Monatsnamen aller Texte außerhalb der Tabellen, und die Dokumentnummern ihrer Links, je in der Reihenfolge der Seite.
ZAHLEN = "ein keine 28 Dezember 2026 Tage Tage Werktag einem Werktag 24 Dezember Tage eine ein höchstens ein zwei Wochen 71 33 drei Monate 308 49 50 ein Tage nicht 30 Tage 60 Tage Tag 2 Euro 350 Euro 5 Tag keine einem ein nicht ein acht Wochen drei Monaten nicht einen 20 12 12 26 1 Jänner 2030 1 31 März 1 März zwei Jahren 75 57 15 Jänner 31 Jänner 63 59 79 einer 31 Jänner einen zwei Wochen einer 15 Jänner Jahr 30 April 15 20 10 15 nicht nicht Tag Tag einer fünf Tage einem nicht nicht nicht nicht zwei Wochen vier einem Werktag 24 Dezember nicht nicht 73 vier Wochen zwei Wochen nicht einer Woche nicht 9 nicht drei Werktage 73 70 69 vier Monaten 75 2027 6 7 September 13 14 September 10 nicht 23 Juni nicht einen 10 einer spätestens Tagen eine einem frühestens zwei Wochen spätestens vier Wochen Tage 2027 5 Oktober 12 Oktober einem 23 einer spätestens vier Wochen 22 September 2027 25 August Tag 74 40 nicht 2027 17 September 24 September 42 keine ein 18 nicht spätestens Tag ein Werktag nicht 20 einen vier Wochen drei Monaten sechs Monaten drei einen drei Monaten vier Wochen eine 68 67 367 2026 16 Oktober 2023 28 April 2028 eine einem 28 April 2026 nicht 21 28 April 2027 58 19 Jänner 2013 19 Jänner 2033 einen 41 drei Tagen kein drei Tagen zwei Tagen nicht 39 spätestens Tag 43 einer höchstens eine Woche Tag 51 einen 102 einen einer Woche 40 1 November 15 April 102 zwei ein Jahr 79 30 Juli 2026 30 Mai 2027 30 Juli 2027 132 38 eine ein ein zwei Jahren zwei Jahren ein drei Jahre keine 30 drei Jahre 1 Juli 2017 zwei ein Jahr 4 4 vier Monate nicht einer nicht 24 eine Woche Woche 57 60 Woche zwei Wochen 93 108 5 nicht frühestens nicht 42 2024 1 Jänner 2021 nicht spätestens 31 Dezember 2026 24 2 10 Dezember 2026 zwei Wochen 24 Dezember 28 Dezember 2026 29 Dezember nicht eine 1 Jänner 2026 spätestens 31 Dezember 2027 ein eine 80 4 14 Tagen 461 2 15 Juli 17 August 24 Dezember 6 Jänner 222 39 4 23 ein eine einen 27 nicht vier Wochen 14 Tage 521 eine ein nicht 54 keine einer 26 November 2026 24 Dezember 6 Jänner 7 Jänner 2027 eine 14 Tage 11 kein einem 18 50 Euro 1 höchstens zwölf Monate 12 nicht ein 3 nicht spätestens einen Monat nicht 3 keine 14 Tage ein zwei Werktagen 13 zwei Jahre ein Jahr ein Jahr 10 4 933 4 nicht 9 12 März 2027 14 Tage 26 März 30 März nicht 26 März einer 31 Mai 2027 zwei Monate frühestens sechs Monaten sechs Monate nicht 16 6 sechs Monaten 17 8 18 2 19 2 5 März 2027 5 März 2030 Tag nicht 33 1 Tag spätestens einen Monat 30 frühestens sechs Monate einem Jahr drei Monaten 29 einer nicht höchstens 6 Monate nicht 53 ein 15 Monats Werktag höchstens sechs Monate höchstens ein Jahr 6 31 Jänner 2027 spätestens 31 Dezember 2026 Monate drei Jahren zwei Wochen einer 107 nicht zwei Wochen einem nicht 106 sechs Monate fünf Jahren ein sechs Monaten 17 34 Tag nicht nicht Tagen eine drei Monate nicht eine einer Woche einer drei Monaten zwei Monate spätestens fünf 10 2 spätestens 31 Dezember 78 spätestens 68 spätestens einem 227 nicht einem 230 4 höchstens ein Monat 19 20 1159 mindestens zwei Wochen Woche 19 nicht nicht sechs Monaten vier Wochen 26 Wochen vier Wochen 13 Wochen 19 nicht Monat nicht nicht eine nicht 26 drei Monaten einem Jahr nicht 44 8 124 Monat einem Tag 64 zwei Jahre einer einem nicht 14 15 26 51 nicht einer Woche Tag spätestens nicht spätestens zehn 3 14 spätestens zehn nicht nicht 72 31 Dezember 2024 31 Dezember 2026 nicht 1 Jänner 2027 10 Dezember 2026 10 März 2027 11 März drei Jahre frühestens ein Jahr dreißig Jahre einem spätestens vier Wochen 2027 4 Juni 11 Juni fünf Tagen acht 31 einer 31 Dezember 29 einer eine 30 November einem 30 einer eine Woche fünf 30 nicht einer Woche nicht 1 September 2027 eine 45 33 ein zwei Wochen vier Wochen nicht höchstens vier Wochen ein zwei Wochen mindestens vier Tage vier vier nicht 44 57 7 einen einer Woche mindestens zwei Wochen 63 sechs Monate nicht zehn Jahre drei Jahre nicht nicht nicht sechs Monate 158 ein drei Jahren höchstens dreißig Jahre 1487 14 nicht eine mindestens vier Wochen 157 spätestens drei Wochen 8 Jänner 2027 22 Jänner 15 Jänner Tag einem 12 spätestens vier Wochen einer 8 März 2027 8 Februar 13 2025 26 30 Juni 2027 2026 1 Jänner 31 Dezember 2027 30 30 eine einen vier Wochen 11 Jänner 2027 8 Februar sechs Monaten nicht zwei Wochen eine 43 44 2027 1 März 2027 28 Februar 30 September 58 4 Tag zwölf Monate eine eine eine keine spätestens zwölf Monaten einer zwei Wochen 28 April 2026 nicht 43 vier Monaten drei Monate nicht 29 40 sechs Monate ein nicht drei Jahren 33 mindestens sechs Monate 29 38 einen Monat 1 März 2027 1 April 50 12 März 2026 drei Jahre 12 März 2027 12 März 2030 15 Jänner 2027 15 Februar 2027 drei Jahren 1486 mindestens drei drei Monate einer 54 5 spätestens 10 Jahren 6 10 Jahre 13 eine nicht 3 Dezember 2026 3 Dezember 2029 4 Dezember 2029 nicht einen 31 Dezember Tag einen nicht nicht 278 279 fünf Monate acht Monaten 27 ein neun Monaten 22 Monate 21 22 fünf Monate nicht 18 31 Dezember 2026 31 Mai 2027 31 August 2027 30 September 2027 Tag 31 Dezember nicht einem Tag 31 Oktober 2022 22 Juli 2019 30 Juni 2022 zwölf Monate 31 Oktober 2022 nicht 2 19 1 30 Oktober 2022 30 Juni 2023 neun Monate neun Monate nicht Tage Tag nicht Wochen eine Monaten Monats nicht 33 eine nicht einer Tag 169 einer ein Tag nicht 17 24 Dezember eine 33 2 108 3 nicht eine nicht Tage Tagen"
BELEGE = "NOR40254634 NOR40235311 NOR40145137 NOR40280810 NOR40280811 NOR40240057 NOR40240067 LNO40052166 NOR40273733 NOR40273733 NOR40264633 NOR40212116 NOR40196984 NOR40281990 NOR40244999 NOR40245009 NOR40281999 NOR40212048 NOR40247612 NOR12014379 NOR40150743 NOR40190825 NOR40271965 NOR40185002 NOR40277418 NOR40277026 NOR40089384 NOR40279609 NOR40277023 NOR40279609 NOR40279592 NOR40279604 NOR40277414 NOR40277333 NOR40277399 NOR40277349 NOR40124567 NOR40124564 NOR40124905 NOR40124990 NOR40106053 NOR40105052 NOR40234037 NOR40162337 NOR40245435 NOR40279239 NOR40162338 NOR40204682 NOR40204683 NOR40176283 NOR40279639 NOR40237220 NOR40237226 NOR40105103 NOR40162138 NOR40273695 NOR40123098 NOR12097081 NOR40168637 NOR12092403 NOR40178133 NOR12113465 NOR40167615 NOR40124981 NOR40070988 NOR12097392 NOR12092388 NOR40198599 NOR40273789 NOR12113709 NOR40243247 NOR40206209 NOR40221519 NOR40027456 NOR40221520 NOR40027492 NOR12034228 NOR12039977 NOR40212095 NOR40245005 NOR40230637 NOR40245011 NOR40247615 NOR40273727 NOR40280800 NOR40235305 NOR40212112 NOR40173157 NOR40173068 NOR40173260 NOR40204947 NOR40130084 NOR40275505 NOR40217813 NOR40217817 NOR40232425 NOR40232442 NOR40232444 NOR40246755 NOR40271925 LNO40014742 LNO40014742 LNO40046261 NOR40108842 NOR12015045 NOR40153328 NOR12036592 NOR40214165 NOR40167724 NOR12160322 NOR40275603 NOR40029832 NOR40167773 NOR12037024 NOR40249084 NOR40254631 NOR12112274 NOR40096031"
ZAHLWORT = (r"\d+|\b(?:ein(?:e[rmn]?)?|zwei|drei|vier|fünf|sechs|sieben|acht|neun|zehn|elf|zwölf|vierzehn|dreißig)\b"
            r"|\b(?:Tag(?:e|en)?|Werktag(?:e|en)?|Woche(?:n)?|Monat(?:e|en|s)?|Jahr(?:e|en|s)?|Euro|Uhr|Jänner|Februar|März|April|Mai|Juni"
            r"|Juli|August|September|Oktober|November|Dezember|frühestens|spätestens|höchstens|mindestens|nicht|kein(?:e)?)\b")
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
BEREICH = {"behoerde": "Behörde und Steuer", "gericht": "Gericht", "kauf": "Kauf und Vertrag", "versicherung": "Versicherung", "wohnen": "Wohnen",
           "arbeit": "Arbeit", "arbeitslosKind": "Arbeitslos, Studium, Kind und Pflege", "familieErbe": "Familie und Erbe",
           "wohnsitz": "Wohnsitz, Aufenthalt und Staatsbürgerschaft", "schaden": "Schaden und Verjährung", "firma": "Firma: Jahresabschluss"}
# Daten im Beispieltext, die nicht als Literal im Satz stehen: rechnerisches Ende und Grenzen der Hemmung.
SOLL_SUMMEN = "7f98368aef 5e0332b33d 73dbc771d8 6324f89e25 43f6406b4c b70d19fb79 4d2dfedc52 3eb21dae51 31a87a660a 972234988d 7176923382 7f98368aef 35a65ab95c bc1ecb9290 562f426b38 2abe8433c7 1d2185de43 d79171ebfd 1dbdc8eaed 9a8a7b29c9 df1a829144 74f2231e7f 5a60476a27 2b3931a799 b17615fa4a 951b0ff266 7f98368aef f3d5391184 19328d398c b3bf748746 f3d1ec9cf9 7c6e44fc2d c9493593d4 dd8428e58b a539bbfb11 c3f7037764 51bb884623 afc9c75ddb c7fa2fabef 76b3f6171c 1b642bff64 a7d7f885ac 0f251de190 5b084fc311 639c2d40f0 bd9bdc5ca2 3f8afbcfa7 f0f000011b a3fe98cdf3 24f64568aa dfb5ec875b 8d767eb10a d9e53a91d2 0259952f7d d9d07e3c79 0914af9010 ffb9077953 c89f099428 7f98368aef 093d6b5e3f 598b7e9b09 e1940fdfa8 abfdcdcde2 7f98368aef 22cd377d11 13c0446bc4 4c71e6b6aa bc4bc48060 0fcd661724 468afd6d96 ee445b2b6d 1091861ac6 5c6f232d6f 9c33f9d5b4 ceca38bcfe f5075aa17b 9dbc5dd662 0112a524a6 25232410a3 06f677f03b d2069c9268 3bfc541f73 ed05ebd342 ce031590de 4ea48b9485 4c4474b131 58c1b7ba23 e67376f726 a01901dcf1 6f251f4620 5965d689b1 3cfdffefaf d59b86a5bb 90e2e79841 6e7d8c884c 07d8310832 0cc3edaadd 03dc6d033b 1889d7feaf 669f258292 785f830965 09e03483ea ffc44fd6fe 7f98368aef 6cb44e4181 af9156807a 23f41e85fe 108687b4a2 b457d2018e 230b8c49e7 3f64b586ab b18123790a df63ab9639 05c5e1ee85 2d70477df9 df7960923f a6ccf1a07e 3f159a7686 c522e3f9f8 98c3d5f5a7 c3867c28ae 54fa1ddcf7 4febb555c4 7f98368aef edeeb1db8f b3c81d6c58 13f1c423f5 964008dcbd 8100915d44 7c4b6499b6 13de323c92 64fcafe75a e491a363eb 9c83c11cb7 7f98368aef 603c9a7cee 7fa43e9638 e0506fedd7 1e0c72f7e7 f0d5813ced 1b4c7073ed d2a6d3ce79 a1310e5afc 184ecd0829 d056537dea 76bfe9e0a4 419a2c88bd 41405697c7 780ebe5b26 e6399bd441 4cb7173195 c7b82c102e 7b304b5d5c 81c783bea6 1bc5718e1d fd2ba12306 e5c440d049 7f98368aef 7cec280e26 796257c33c fc3b62830d e0ae945207 58e7132983 e5f4f820bc 3e1c718da1 eb0b010a69 bcb9ad7d73 7c654052dd b91077686f bcec1d8c92 efc9ffc30e 66fba16038 9ee8c8cb16 e3795e48c1 2a3bbede8c a457bad845 2d558999d7 53a40b7aba c9628a89d2 5ecba8a719 7f98368aef 05a19cff13 bb092a99ef 2c0a1a151b d5142f890e 9f4d8a2442 0e728a7cd1 de65fd5266 b37be70095 6d1e5bf1f3 02a1cd2cfd ae9cd5b381 dc5af45126 6b42751c0f a92dfcc773 6dd10709c5 b3efdbfffa 7f4602b932 d843210d88 ece4e3b08a aec03468b6 2ecde1c35c c541eb11c5 2514cc5a51 502ac4d923 12029fbb3a 130f969a5a 3b8419316d b975f609dd 0f581ad972 cb8157cc6e a624043684 5b24632b8f ed4f4addd2 3c92952b28 9c8b378a8c 948abcbbbb a6ff12a5a8 116138434b ad7447634e 740c8d9b11 997ccd4ce0 501d0b810d 0c98e202e2 b0a8990102 b752c403f3 cb5ef77b8d 54f16b8f55 a5a0c5e96d c53dc9f4a5 232a01b131 289568cbed 8cd59e6232 fabc13000b 67763c7b1c e7814db655 e0a47f8422 aaa873b9f6 07670fd804 b5b6e8505a 78ff2cacd8 52786e40bf 8f3dd83937 01d0d97f75 7cafb3202b e7dfc38c3a ffb16f4328 e587e9f2ba e41504541a 025aebc92d daafe8d427 0ba5f4f40b 959b9347c4 ef75ca235c 7f98368aef f503644770 1e25cf65cd 528efb112b ea1fa2d8e6 bb59d2aaea 31629a19cc 89e863f1fd 9975033a47 85d0ffd1b6 bb25ccac1e 3b67c51cab f2e5ad43e4 b831300ace 09016939e4 c61968c902 5ec643ba23 59f202c68a 5cc9a9da09 9f711c2472 7f98368aef 8681d2e1d2 5d36afffe2 7b4b252f85 d4219c36ac 5ae9ed5752 b52b3ea372 2cfc872d5c 7346d7747f 0c72eab451 ff8d13ea84 1cd95c68ca a769744820 d505a7f874 4597a8034d 85635bbb3e 0a673d2107 7f98368aef 0854c6c4b0 7cc8399360 43a387fba6 5879c20ede 04e97982e7 469e9bd6f3 c57d97c9c1 706c77a0fd 7f98368aef 84a3c51d60 d2473416b2 d93e2df92f d719d51502 14ab2e45ec a1fc4c95b1 88015e7e3c 5c2880835c 7096a3f154 4c62461f6f 69d0cd1707 fcd9bfeffc f321942b8d e6fd16942d d65f17e341 d2ff79b174 c1824d331f 7f98368aef fcba77d778 d899fdf240 e9e4e3b35d fe6ab41f89 a79b43e28c b341d50ce0 f0cf6f237a c9adeb5d12 fe04c572c0 3b6123f5f2 7d01b0e718 e9bf925829 e99d82dfdb 1b1b9675f0"
SOLL_REST = "69701e169e"
# Die Fehlerseite zu § 4 Abs 3 COVID-19-GesG, als Ganzes.
SOLL_FEHLERSEITE = "ccada39ab1"
ZUSAETZLICH = {"behoerde": {(2026, 12, 24), (None, 12, 24)}, "gericht": {(None, 12, 24), (None, 1, 6)}, "kauf": {(None, 3, 26)},
               "familieErbe": {(2026, 3, 12)}}

# Zeilen ohne Modell: Für die Frist gibt es (noch) kein Modul.
OHNE_MODELL = {"studAusland", "nagAufenthaltskarte", "nagBehebung", "stbgAnzeige"}

fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


def zuordnung(anfang: str, ende: str, wert: str) -> dict[str, str]:
    """`def f : Zeile → …` mit Zeilen `| .a | .b => wert` (auch über zwei Zeilen)."""
    ergebnis: dict[str, str] = {}
    text = abschnitt(anfang, ende)
    for namen, w in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*" + wert, text):
        for n in re.findall(r"\.(\w+)", namen):
            ergebnis[n] = w
    return ergebnis


def frist(art: str, n: str) -> str:
    return f"{n} {EINHEIT[art][0] if n == '1' else EINHEIT[art][1]}"


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
dauer = {n: w.split() for n, w in zuordnung("def dauer ", "/-- Eine zweite", r"\.(\w+ \d+)").items()}
zusatz_art = {}
for namen, art, d in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*\.(danach|hoechstens)\s+\(\.(\w+ \d+)\)",
                                abschnitt("def zusatz ", "/-- Womit")):
    for n in re.findall(r"\.(\w+)", namen):
        zusatz_art[n] = (art, d.split())
beginn = zuordnung("def beginn ", "/-- Was mit dem Ende", r"\.(\w+)")
frei = zuordnung("def frei : Zeile", "/-! ## Die Fristen", r"\.(\w+)")

alle_zeilen = SEITE.splitlines()
covid_ab = alle_zeilen.index(COVID_KOPF) if COVID_KOPF in alle_zeilen else None
covid_zeilen = []
if covid_ab is None:
    fehler.append("Kopfzeile der COVID-Tabelle fehlt oder geändert")
    covid_bis = 0
else:
    covid_bis = covid_ab + 2
    while covid_bis < len(alle_zeilen) and alle_zeilen[covid_bis].startswith("|"):
        covid_zeilen.append(alle_zeilen[covid_bis])
        covid_bis += 1
if covid_zeilen != SOLL_COVID:
    fehler.append("COVID-Tabelle geändert: " + " / ".join(z for z in covid_zeilen if z not in SOLL_COVID or True)[:600])
haupt = alle_zeilen if covid_ab is None else alle_zeilen[:covid_ab] + alle_zeilen[covid_bis:]
if ERKLAERUNG_KOPF not in haupt:
    fehler.append("Kopfzeile der Tabelle zur Steuererklärung fehlt oder geändert")
else:
    ab = haupt.index(ERKLAERUNG_KOPF)
    bis = ab + 2
    while bis < len(haupt) and haupt[bis].startswith("|"):
        bis += 1
    if haupt[ab + 2:bis] != SOLL_ERKLAERUNG:
        fehler.append("Tabelle zur Steuererklärung geändert")
    haupt = haupt[:ab] + haupt[bis:]


def datum(t: tuple) -> str:
    return f"{t[2]}. {MONATE[t[1] - 1]} {t[0]}"


def jahreszeile(jahr: int) -> str:
    """Zeile der Tabelle zum 31. Dezember aus den `= .ja`-Tagen von `jahresabschluss_covid_zeilen`."""
    satz = abschnitt("theorem jahresabschluss_covid_zeilen ", "decide +kernel")
    ja = re.findall(rf"(aufstellung|offenlegung)Rechtzeitig ⟨{jahr}, 12, 31⟩ ⟨(\d+), (\d+), (\d+)⟩(?: \.(\w+))? = \.ja", satz)
    tage = {(art, w): datum((int(j), int(m), int(t))) for art, j, m, t, w in ja}
    mit = tage.get(("aufstellung", "ja"))
    ohne = tage.get(("aufstellung", "nein"))
    spaeter = mit if ohne else "keine Verlängerung"
    return f"| {jahr} | {ohne or mit} | {spaeter} | {tage.get(('offenlegung', ''))} |"


jahr_ab = haupt.index(JAHR_KOPF) if JAHR_KOPF in haupt else None
if jahr_ab is None:
    fehler.append("Kopfzeile der Tabelle zum 31. Dezember fehlt oder geändert")
else:
    jahr_bis = jahr_ab + 2
    while jahr_bis < len(haupt) and haupt[jahr_bis].startswith("|"):
        jahr_bis += 1
    ist_jahre = haupt[jahr_ab + 2:jahr_bis]
    soll_jahre = [jahreszeile(j) for j in (2019, 2020, 2021, 2022)]
    if ist_jahre != soll_jahre:
        fehler.append(f"Tabelle zum 31. Dezember: {ist_jahre} statt {soll_jahre}")
    haupt = haupt[:jahr_ab] + haupt[jahr_bis:]
# „Behörde und Steuer“ hat fünf Unterabschnitte mit je einer Tabelle.
if [z for z in haupt if z.startswith("| Anlass")] != [KOPF] * (len(BEREICH) + 4):
    fehler.append("Eine Kopfzeile der Tabellen fehlt oder ist geändert")
seite_zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in haupt
                if z.startswith("|") and not z.startswith(("| Anlass", "|---"))]
if len(seite_zeilen) != len(zeilen):
    fehler.append(f"Seite hat {len(seite_zeilen)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, seite_zeilen):
    if len(z) != 6:
        fehler.append(f"{name}: {len(z)} Zellen")
        continue
    soll = frist(*dauer[name])
    if name in zusatz_art:
        art, d = zusatz_art[name]
        soll += (f" + {frist(*d)}" if art == "danach" else f", höchstens {frist(*d)}")
    for spalte, ist, erwartet in (("Dauer", z[1], soll), ("Ab wann", z[2], AB_WANN[beginn[name]]), ("Freie Tage", z[3], FREI[frei[name]])):
        if ist != erwartet:
            fehler.append(f"{name}: „{spalte}“ {ist!r} statt {erwartet!r}")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+)\.lean\)", z[5])
    if not pfade and name not in OHNE_MODELL:
        fehler.append(f"{name}: Link auf das Modell fehlt")
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / f"{p}.lean").is_file()]

if [s[0] for s in SOLL] != zeilen:
    fehler.append("Die Liste SOLL und die Zeilen des Moduls haben verschiedene Kennungen oder Reihenfolge")
for (name, anlass, folge, paragraph, nor, pfad), z in zip(SOLL, seite_zeilen):
    if len(z) != 6:
        continue
    ist = (z[0], z[4], " + ".join(t for t, _ in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", z[5]) if t != "Modell"),
           " ".join(re.findall(r"/((?:NOR|L[A-Z]{2})\d+)/", z[5])), " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[5])))
    for was, i, soll in zip(("Anlass", "Versäumt", "Paragraph", "Dokumentnummer", "Modulpfad"), ist, (anlass, folge, paragraph, nor, pfad)):
        if i != soll:
            fehler.append(f"{name}: {was} geändert ({i!r} statt {soll!r})")

PROSA = "\n".join(z for z in SEITE.splitlines() if not z.startswith("|"))
ist_belege = " ".join(re.findall(r"/((?:NOR|LNO)\d+)/", PROSA))
ist_zahlen = " ".join(re.findall(ZAHLWORT, re.sub(r"\]\([^)]*\)", "]", PROSA)))
if ist_belege != BELEGE:
    fehler.append(f"Belege der Hinweise geändert: {ist_belege!r} statt {BELEGE!r}")
if ist_zahlen != ZAHLEN:
    fehler.append(f"Zahlen der Hinweise geändert: {ist_zahlen!r} statt {ZAHLEN!r}")


def daten(text: str) -> set[tuple]:
    return {(int(j) if j else None, MONATE.index(m) + 1, int(t))
            for t, m, j in re.findall(r"(\d+)\. (" + "|".join(MONATE) + r")(?: (\d{4}))?", text)}


beispiele = {n: [(int(a), int(b), int(c)), (int(d), int(e), int(f))] for n, a, b, c, d, e, f in re.findall(
    r"\| \.(\w+) => \(⟨(\d+), (\d+), (\d+)⟩, ⟨(\d+), (\d+), (\d+)⟩\)", MODUL)}
for name, titel in BEREICH.items():
    teil = SEITE[SEITE.index(f"## {titel}\n"):]
    teil = teil[:teil.find("\n## ", 3)] if teil.find("\n## ", 3) > 0 else teil
    if "**Beispiel:**" not in teil:
        fehler.append(f"{name}: Beispiel fehlt")
        continue
    text = " ".join(teil[teil.index("**Beispiel:**"):].split("\n\n")[0].split())
    satz = abschnitt(f"theorem beispiel_{name} ", "decide +kernel")
    literale = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", satz)}
    erlaubt = set(beispiele[name]) | literale | ZUSAETZLICH.get(name, set())
    ist = daten(text)
    ohne_jahr = {(m, t) for _, m, t in erlaubt}
    fremd = {d for d in ist if (d[0] is not None and d not in erlaubt) or (d[0] is None and d[1:] not in ohne_jahr)}
    if fremd:
        fehler.append(f"{name}: Daten im Beispiel ohne Satz: {sorted(fremd, key=str)}")
    for j, m, t in beispiele[name]:
        if not any(d[1:] == (m, t) and d[0] in (j, None) for d in ist):
            fehler.append(f"{name}: Das Beispiel nennt den {t}. {MONATE[m - 1]} {j} nicht")

for slug in re.findall(r"\]\(fragen/([\w-]+)\.html", SEITE):
    titel = []
    for datei in (ROOT / "AustrianLawLean/Fragen").glob("*.lean"):
        kopf = re.search(r"^# (?:Fragen:\s*)?(.+)$", datei.read_text(encoding="utf-8"), re.M)
        t = kopf.group(1).strip().lower() if kopf else datei.stem.lower()
        for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
            t = t.replace(a, b)
        titel.append(re.sub(r"[^a-z0-9]+", "-", t).strip("-"))
    if slug not in titel:
        fehler.append(f"Link auf fragen/{slug}.html: keine Fragen-Datei mit diesem Titel")

# Jedes Datum der COVID-Tabelle und der Absätze danach steht in einem Satz des Moduls.
def literale_von(name: str) -> set[tuple]:
    satz = abschnitt(f"theorem {name} ", "decide +kernel")
    return {(int(j), int(m), int(t)) for j, m, t in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", satz)}


pruefen = [("\n".join(covid_zeilen), "jahresabschluss_covid_tabelle", set())]
for anfang, (name, extra) in DATEN_SAETZE.items():
    if anfang not in SEITE:
        fehler.append(f"Absatz {anfang} fehlt")
        continue
    pruefen.append((" ".join(SEITE[SEITE.index(anfang):].split("\n* ")[0].split("\n\n")[0].split()), name, extra))
for text, name, extra in pruefen:
    erlaubt = literale_von(name) | extra
    ohne_jahr = {(m, t) for _, m, t in erlaubt}
    fremd = {d for d in daten(text) if (d[0] is not None and d not in erlaubt) or (d[0] is None and d[1:] not in ohne_jahr)}
    if fremd:
        fehler.append(f"Daten ohne Satz {name}: {sorted(fremd, key=str)}")


# Jedes Datum der Tabelle zur Steuererklärung steht als `tagNr` im Modul.
ERKLAERUNG = (ROOT / "AustrianLawLean/BAO/Erklaerung133.lean").read_text(encoding="utf-8")
belegt = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"tagNr (\d{4}) (\d+) (\d+)", ERKLAERUNG + abschnitt("theorem beispiel_voranmeldung ", "decide +kernel"))}
belegt |= literale_von("beispiel_wettterminalabgabe")
fremd = {d for d in daten("\n".join(SOLL_ERKLAERUNG)) if d[0] is not None and d not in belegt}
if fremd:
    fehler.append(f"Daten zur Steuererklärung ohne Satz: {sorted(fremd)}")


# Hinweise zum Pensionsstichtag (§§ 227 Abs 4 und 230 ASVG): Wortlaut auf der Seite und Satz im Modul.
for hinweis in ("* **Schul- und Studienzeiten für die Pension nachkaufen:** Den Antrag stellen Sie spätestens bis zum Stichtag",
                "* **Pensionsbeiträge nach dem Stichtag:** Was Sie nach dem Stichtag für frühere Zeiträume zahlen, zählt für diese Pension nicht."):
    if hinweis not in SEITE:
        fehler.append(f"Hinweis fehlt: {hinweis[:60]!r}")
if "theorem hinweise_pensionsstichtag " not in MODUL:
    fehler.append("Satz hinweise_pensionsstichtag fehlt")

# Antworttexte der Fragen zum Jahresabschluss: jedes Datum steht im Satz darunter.
FRAGEN = (ROOT / "AustrianLawLean/Fragen/Alltagsfristen.lean").read_text(encoding="utf-8")
for name in ("frage_jahresabschluss_fristen_2026", "frage_jahresabschluss_2021", "frage_jahresabschluss_2022"):
    davor = FRAGEN[:FRAGEN.index(f"theorem {name} ")]
    frage = " ".join(davor[davor.rindex("/--"):].split())
    ab = FRAGEN.index(f"theorem {name} ")
    satz = FRAGEN[ab:FRAGEN.index("decide +kernel", ab)]
    erlaubt = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"⟨(\d{4}), (\d+), (\d+)⟩", satz)}
    fremd = {d for d in daten(frage) if d not in erlaubt}
    if fremd:
        fehler.append(f"{name}: Daten in Frage oder Antwort ohne Satz: {sorted(fremd, key=str)}")


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


tabellenzeilen = [z for z in alle_zeilen if z.startswith("|") and not z.startswith("|---")]
ist_summen = " ".join(pruefsumme(z) for z in tabellenzeilen)
ist_rest = pruefsumme("\n".join(z for z in alle_zeilen if not z.startswith("|") or z.startswith("|---")))
ist_fehlerseite = pruefsumme((ROOT / "site/fehler/covid-gesg-bilanzstichtage.md").read_text(encoding="utf-8"))
if "--summen" in sys.argv:
    print(ist_summen)
    print(ist_rest)
    print(ist_fehlerseite)
    sys.exit(0)
if ist_summen != SOLL_SUMMEN:
    for i, (a, b) in enumerate(zip(ist_summen.split(), SOLL_SUMMEN.split())):
        if a != b:
            fehler.append(f"Tabellenzeile {i + 1} geändert: {tabellenzeilen[i][:80]!r}")
            break
    if len(ist_summen.split()) != len(SOLL_SUMMEN.split()):
        fehler.append(f"{len(ist_summen.split())} Tabellenzeilen statt {len(SOLL_SUMMEN.split())}")
if ist_fehlerseite != SOLL_FEHLERSEITE:
    fehler.append("Fehlerseite covid-gesg-bilanzstichtage.md geändert")
if ist_rest != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(seite_zeilen)} Zeilen und {len(BEREICH)} Beispiele stimmen mit dem Modul überein")
