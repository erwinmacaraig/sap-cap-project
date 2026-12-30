using my.LDOshop as db from '../db/schema'; 

service LDOshopService {
    entity Books as projection on db.Books;
}